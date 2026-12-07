import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';
import 'package:third_projects/widget/setting_widgets/rounded_action_dialog.dart';

Future<void> showAccountDetailsDialog(BuildContext context, User user) async {
  final name = user.displayName ?? '';
  final email = user.email ?? '';

  await showDialog<void>(
    context: context,
    builder: (ctx) => RoundedActionDialog(
      showCornerAccent: true,
      header: SizedBox(
        width: 74,
        height: 74,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            const CircleAvatar(
              radius: 34,
              backgroundColor: kManagerGreen,
              child: Icon(Icons.person, color: Colors.white, size: 38),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(2.5),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 11,
                  backgroundColor: kManagerGreen,
                  child: Icon(Icons.check, color: Colors.white, size: 14),
                ),
              ),
            ),
          ],
        ),
      ),
      title: 'Account',
      dividerBeforeBody: true,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (name.isNotEmpty) ...[
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kManagerDark,
              ),
            ),
            const SizedBox(height: 4),
          ],
          if (email.isNotEmpty)
            Text(
              email,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: kManagerSubtitle),
            ),
        ],
      ),
      footer: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () => Navigator.pop(ctx),
          style: ElevatedButton.styleFrom(
            backgroundColor: kManagerGreen,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const StadiumBorder(),
          ),
          child: const Text(
            'Close',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ),
  );
}
