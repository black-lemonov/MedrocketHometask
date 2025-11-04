import 'package:flutter/material.dart';
import 'package:medrocket_home_task/resources/medrocket_colors.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: MedrocketColors.lightGreyButton,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: MedrocketColors.blueButton,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
