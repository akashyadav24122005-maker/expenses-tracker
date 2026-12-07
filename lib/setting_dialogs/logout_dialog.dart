import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';
import 'package:third_projects/widget/setting_widgets/rounded_action_dialog.dart';

Future<void> showLogoutDialog(BuildContext context) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (ctx) => RoundedActionDialog(
      header: SizedBox(
        width: 104,
        height: 80,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: kManagerLightGreen.withValues(alpha: 0.75),
              child: const Icon(Icons.logout, color: kManagerGreen, size: 32),
            ),
            const Positioned(
              top: 2,
              right: 2,
              child: CustomPaint(
                size: Size(22, 22),
                painter: _BurstLinesPainter(color: kManagerGreen),
              ),
            ),
          ],
        ),
      ),
      title: 'Logout',
      body: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 8),
          Text(
            'Do you want to log out?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: kManagerSubtitle),
          ),
          SizedBox(height: 8),
        ],
      ),
      footer: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(ctx, false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kManagerGreen,
                  side: const BorderSide(color: kManagerGreen, width: 1.4),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kManagerGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  if (confirm == true) {
    await FirebaseAuth.instance.signOut();
  }
}

class _BurstLinesPainter extends CustomPainter {
  const _BurstLinesPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(size.width * 0.15, size.height * 0.35),
      Offset(size.width * 0.30, size.height * 0.05),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.45, size.height * 0.55),
      Offset(size.width * 0.85, size.height * 0.30),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.55, size.height * 0.82),
      Offset(size.width * 0.95, size.height * 0.82),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _BurstLinesPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
