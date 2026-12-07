import 'package:flutter/material.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';
import 'package:third_projects/widget/setting_widgets/rounded_action_dialog.dart';

Future<void> showInvalidInputDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => RoundedActionDialog(
      header: CircleAvatar(
        radius: 34,
        backgroundColor: Colors.red.shade50,
        child: Icon(
          Icons.error_outline_rounded,
          color: Colors.red.shade600,
          size: 38,
        ),
      ),
      title: 'Invalid Input',
      body: const Padding(
        padding: EdgeInsets.only(top: 8, bottom: 4),
        child: Text(
          'Please make sure a valid title, amount, date and category was entered.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            height: 1.4,
            color: kManagerSubtitle,
          ),
        ),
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
            'Okay',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  );
}
