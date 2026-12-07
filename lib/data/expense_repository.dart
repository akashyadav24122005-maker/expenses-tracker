import 'dart:convert';
import 'package:flutter/foundation.dart' hide Category;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:third_projects/models/expense.dart';

/// OPTIONAL one-time import of the OLD shared data.
///
/// Before user isolation, every account shared one box called `expensesBox`.
/// Nobody can see that old box any more. To move its expenses into ONE
/// account: paste that account's UID here (Firebase console -> Authentication
/// -> Users -> "User UID"), run the app and log in with that account once,
/// then set this back to ''.
/// While this is '' the old data is simply never shown to anybody.
const String _legacyOwnerUid = '';

/// All expense storage for ONE signed-in user.
///
/// Every Firebase UID gets its own Hive box, so a user's records can never be
/// read, changed or deleted through another user's repository. Closing the
/// repository (on logout) removes that user's data from memory; the data stays
/// on disk for the next login.
class ExpenseRepository {
  ExpenseRepository._(this.uid, this._box);

  /// The Firebase UID this repository belongs to.
  final String uid;
  final Box<Expense> _box;

  static const String _boxPrefix = 'expenses_';
  static const String _legacyBoxName = 'expensesBox';

  // Opening and closing run strictly one after another. Hive unregisters a
  // closing box only AFTER close() has started, so without this queue a quick
  // logout -> login could be handed a box that is half closed.
  static Future<void> _queue = Future<void>.value();

  static Future<T> _enqueue<T>(Future<T> Function() task) {
    final result = _queue.then((_) => task());
    _queue = result.then<void>((_) {}, onError: (_) {});
    return result;
  }

  /// Name of the Hive box that belongs to [uid].
  ///
  /// Hive lowercases box names but Firebase UIDs are case-sensitive, so the UID
  /// is hex-encoded. Two different UIDs can therefore never share a box.
  static String boxNameFor(String uid) {
    final hex = utf8
        .encode(uid)
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return '$_boxPrefix$hex';
  }

  /// Opens (or creates) the box of [uid]. Call this before showing any data.
  static Future<ExpenseRepository> open(String uid) async {
    if (uid.isEmpty) {
      throw ArgumentError.value(
        uid,
        'uid',
        'A signed-in user always has a UID',
      );
    }

    return _enqueue(() async {
      final box = await Hive.openBox<Expense>(boxNameFor(uid));
      await _importLegacyData(uid, box);
      if (kDebugMode) debugPrint('Hive: opened box ${box.name}');
      return ExpenseRepository._(uid, box);
    });
  }

  /// Notifies listeners whenever this user's expenses change.
  late final ValueListenable<Box<Expense>> listenable = _box.listenable();

  /// This user's expenses, newest first.
  List<Expense> get expenses => _box.values.toList().reversed.toList();

  /// Sum of this user's expenses: all of them, or only one [category].
  double total([Category? category]) {
    double sum = 0;
    for (final expense in _box.values) {
      if (category == null || expense.category == category) {
        sum += expense.amount;
      }
    }
    return sum;
  }

  Future<void> add(Expense expense) async {
    await _box.add(expense);
  }

  /// Replaces the record stored under [key] with [updated].
  Future<void> update(dynamic key, Expense updated) => _box.put(key, updated);

  Future<void> delete(Expense expense) => expense.delete();

  /// Puts a deleted record back under its old key (used by Undo).
  Future<void> restore(dynamic key, Expense expense) => update(key, expense);

  /// Closes this user's box. Call it when the user logs out.
  Future<void> close() {
    return _enqueue(() async {
      if (_box.isOpen) await _box.close();
      if (kDebugMode) debugPrint('Hive: closed box ${_box.name}');
    });
  }

  static Future<void> _importLegacyData(String uid, Box<Expense> target) async {
    if (uid != _legacyOwnerUid) return;
    if (!await Hive.boxExists(_legacyBoxName)) return;

    final legacy = await Hive.openBox<Expense>(_legacyBoxName);
    // A HiveObject can live in only one box, so store fresh copies.
    final copies = legacy.values
        .map(
          (old) => Expense(
            title: old.title,
            amount: old.amount,
            date: old.date,
            category: old.category,
          ),
        )
        .toList();

    await target.addAll(copies);
    await legacy.deleteFromDisk();
  }
}
