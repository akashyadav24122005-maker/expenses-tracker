import 'package:flutter/material.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

class RoundedActionDialog extends StatelessWidget {
  const RoundedActionDialog({
    super.key,
    required this.header,
    required this.title,
    required this.body,
    required this.footer,
    this.showCornerAccent = false,
    this.dividerBeforeBody = false,
  });

  final Widget header;
  final String title;
  final Widget body;
  final Widget footer;
  final bool showCornerAccent;
  final bool dividerBeforeBody;

  @override
  Widget build(BuildContext context) {
    final divider = Divider(
      height: 26,
      thickness: 1,
      color: Colors.grey.shade200,
    );

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            children: [
              if (showCornerAccent) ...[
                Positioned(
                  top: -48,
                  left: -48,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kManagerLightGreen.withValues(alpha: 0.35),
                    ),
                  ),
                ),
                Positioned(
                  top: -32,
                  left: -32,
                  child: Container(
                    width: 82,
                    height: 82,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kManagerLightGreen.withValues(alpha: 0.55),
                    ),
                  ),
                ),
              ],
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    header,
                    const SizedBox(height: 14),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: kManagerDark,
                      ),
                    ),
                    if (dividerBeforeBody) divider,
                    body,
                    if (!dividerBeforeBody)
                      divider
                    else
                      const SizedBox(height: 22),
                    footer,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
