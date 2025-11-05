import 'package:flutter/material.dart';
import 'package:medrocket_home_task/resources/medrocket_colors.dart';
import 'package:medrocket_home_task/resources/medrocket_icons.dart';

class InfoTextWidget extends StatelessWidget {
  const InfoTextWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: MedrocketColors.beige,
          ),
          width: double.infinity,
          child: Text(
            text,
            style: TextStyle(fontSize: 14, color: Colors.transparent),
          ),
        ),
        Positioned(bottom: -20, right: -20, child: MedrocketIcons.info),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          width: double.infinity,
          child: Text(text, style: TextStyle(fontSize: 14)),
        ),
      ],
    );
  }
}
