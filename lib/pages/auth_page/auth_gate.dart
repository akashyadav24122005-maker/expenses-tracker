import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:third_projects/data/expense_repository.dart';
import 'package:third_projects/pages/auth_page/login_screen.dart';
import 'package:third_projects/pages/dashboard_screen/expenses.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

/// Decides what to show: the login screen when nobody is signed in, or the app
/// with the signed-in user's OWN data.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _LoadingScreen();
        }

        final user = snapshot.data;
        if (user == null) {
          // Nobody is signed in, so no user's data is open or visible.
          return const LoginScreen();
        }

        // The key ties the session to the UID: a different UID always gets a
        // brand new session, so nothing is ever reused between two users.
        return UserSession(key: ValueKey(user.uid), uid: user.uid);
      },
    );
  }
}

/// Owns the Hive box of ONE signed-in user.
///
/// It opens that user's box BEFORE the dashboard is built, and closes it as
/// soon as the user logs out or another account signs in. That drops the
/// user's data from memory while keeping it safely on disk for the next login.
class UserSession extends StatefulWidget {
  const UserSession({super.key, required this.uid});

  final String uid;

  @override
  State<UserSession> createState() => _UserSessionState();
}

class _UserSessionState extends State<UserSession> {
  late Future<ExpenseRepository> _repositoryFuture;

  @override
  void initState() {
    super.initState();
    _repositoryFuture = ExpenseRepository.open(widget.uid);
  }

  void _retry() {
    setState(() {
      _repositoryFuture = ExpenseRepository.open(widget.uid);
    });
  }

  @override
  void dispose() {
    // Logout or account switch: close this user's box (data stays on disk).
    _repositoryFuture.then((repository) => repository.close(), onError: (_) {});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ExpenseRepository>(
      future: _repositoryFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _StorageErrorScreen(onRetry: _retry);
        }

        final repository = snapshot.data;
        if (repository == null) {
          // The box is still opening: show nothing from any user yet.
          return const _LoadingScreen();
        }

        return Expenses(repository: repository);
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator(color: kManagerGreen)),
    );
  }
}

/// Only shown in the rare case that the user's local storage cannot be opened.
class _StorageErrorScreen extends StatelessWidget {
  const _StorageErrorScreen({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: kManagerGreen),
              const SizedBox(height: 12),
              const Text(
                'Could not open your data.',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kManagerGreen,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Try again'),
              ),
              TextButton(
                onPressed: () => FirebaseAuth.instance.signOut(),
                child: const Text(
                  'Logout',
                  style: TextStyle(color: kManagerGreen),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
