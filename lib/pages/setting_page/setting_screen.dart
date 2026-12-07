import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';
import 'package:third_projects/dialogs_box/setting_dialogs/account_dialog.dart';
import 'package:third_projects/dialogs_box/setting_dialogs/logout_dialog.dart';
import 'package:third_projects/widget/setting_widgets/profile_card.dart';
import 'package:third_projects/widget/setting_widgets/setting_menu_tile.dart';
import 'package:third_projects/setting_inside/about.dart';
import 'package:third_projects/setting_inside/help.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = user?.displayName ?? '';
    final email = user?.email ?? '';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (user != null) ...[
            ProfileCard(
              name: name,
              email: email,
              onTap: () => showAccountDetailsDialog(context, user),
            ),
            const SizedBox(height: 22),
          ],
          SettingMenuTile(
            icon: Icons.help_outline,
            iconColor: kManagerGreen,
            label: 'Help',
            labelColor: kManagerDark,
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const HelpScreen()));
            },
          ),
          const SizedBox(height: 14),
          SettingMenuTile(
            icon: Icons.info,
            iconColor: kManagerGreen,
            label: 'About',
            labelColor: kManagerDark,
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const AboutScreen()));
            },
          ),
          const SizedBox(height: 14),
          SettingMenuTile(
            icon: Icons.logout,
            iconColor: Colors.red.shade600,
            label: 'Logout',
            labelColor: Colors.red.shade600,
            onTap: () => showLogoutDialog(context),
          ),
        ],
      ),
    );
  }
}
