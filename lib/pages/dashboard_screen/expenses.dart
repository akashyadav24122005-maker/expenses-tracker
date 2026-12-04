import 'package:flutter/material.dart';
import 'package:third_projects/pages/setting_page/setting_screen.dart';
import 'package:third_projects/widget/expenses_list.dart';
import 'package:third_projects/models/expense.dart';
import 'package:third_projects/widget/new_expense.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  late Box<Expense> expenseBox;

  int indexValue = 0;

  @override
  void initState() {
    super.initState();
    expenseBox = Hive.box<Expense>('expensesBox');
  }

  double get totalAmount {
    double total = 0;
    for (final expense in expenseBox.values) {
      total += expense.amount;
    }
    return total;
  }

  double get foodAmount {
    double total = 0;
    for (final expense in expenseBox.values) {
      if (expense.category == Category.food) {
        total += expense.amount;
      }
    }
    return total;
  }

  double get workAmount {
    double total = 0;
    for (final expense in expenseBox.values) {
      if (expense.category == Category.work) {
        total += expense.amount;
      }
    }
    return total;
  }

  double get travelAmount {
    double total = 0;
    for (final expense in expenseBox.values) {
      if (expense.category == Category.travel) {
        total += expense.amount;
      }
    }
    return total;
  }

  double get otherAmount {
    double total = 0;
    for (final expense in expenseBox.values) {
      if (expense.category == Category.other) {
        total += expense.amount;
      }
    }
    return total;
  }

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) {
    expenseBox.add(expense);
  }

  void _removeExpense(Expense expense) {
    final deletedKey = expense.key;
    final deletedExpense = expense;

    expense.delete();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            expenseBox.put(deletedKey, deletedExpense);
          },
        ),
      ),
    );
  }

  Widget _getSelectedScreen() {
    if (indexValue == 2) {
      return const SettingScreen();
    }

    if (indexValue == 1) {
      return ValueListenableBuilder(
        valueListenable: expenseBox.listenable(),
        builder: (context, Box<Expense> box, _) {
          return DetailsScreen(
            totalAmount: totalAmount,
            foodAmount: foodAmount,
            workAmount: workAmount,
            otherAmount: otherAmount,
            travelAmount: travelAmount,
          );
        },
      );
    }

    return ValueListenableBuilder(
      valueListenable: expenseBox.listenable(),
      builder: (context, Box<Expense> box, _) {
        final expenses = box.values.toList().reversed.toList();

        Widget mainContent;

        if (expenses.isEmpty) {
          mainContent = const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image(
                  image: AssetImage('assets/images/LS20261203171753.png'),
                  width: 200,
                ),
                SizedBox(height: 20),
                Text(
                  'No expenses found. Start adding some!',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: kManagerGreen,
                  ),
                ),
              ],
            ),
          );
        } else {
          mainContent = Padding(
            // space so the floating button doesn't cover the last item
            padding: const EdgeInsets.only(bottom: 80),
            child: ExpensesList(
              expenses: expenses,
              onRemoveExpense: _removeExpense,
            ),
          );
        }

        return Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(14, 14, 14, 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: kManagerLightGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.trending_up,
                      color: kManagerGreen,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Container(width: 1, height: 48, color: kManagerGreen),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EXPENSE REPORT',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: kManagerGreen,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Your spending overview',
                          style: TextStyle(
                            fontSize: 15,
                            color: kManagerSubtitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: mainContent),
          ],
        );
      },
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final selected = indexValue == index;
    final color = selected ? Colors.white : const Color(0xFFB9F5C0);

    return Expanded(
      flex: selected ? 5 : 4,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => indexValue = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: selected ? kManagerGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (selected) ...[
                const SizedBox(height: 4),
                Container(
                  width: 70,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kManagerGreen,
        toolbarHeight: 92,
        titleSpacing: 16,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        ),
        title: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.account_balance_wallet,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Expense Management',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Track • Manage • Save',
                    style: TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InkWell(
              onTap: _openAddExpenseOverlay,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF008A1A),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 67,
          margin: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          decoration: BoxDecoration(
            color: kManagerGreen,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              _navItem(0, Icons.home, 'Home'),
              _navItem(1, Icons.dashboard, 'Manager'),
              _navItem(2, Icons.settings, 'Setting'),
            ],
          ),
        ),
      ),
      floatingActionButton: indexValue == 2
          ? null
          : FloatingActionButton.extended(
              onPressed: _openAddExpenseOverlay,
              backgroundColor: kManagerGreen,
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              icon: const Icon(Icons.add, color: Colors.white, size: 28),
              label: const Text(
                'Add Expense',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
      body: _getSelectedScreen(),
    );
  }
}
