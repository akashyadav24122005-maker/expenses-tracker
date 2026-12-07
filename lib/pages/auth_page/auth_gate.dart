import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:third_projects/pages/auth_page/login_screen.dart';
import 'package:third_projects/pages/dashboard_screen/expenses.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

/// Decides what to show: the app when a user is signed in,
/// the login screen when nobody is.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: kManagerGreen),
            ),
          );
        }

        if (snapshot.hasData) {
          return const Expenses();
        }

        return const LoginScreen();
      },
    );
  }
}
