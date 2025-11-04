import 'package:flutter/material.dart';
import 'package:medrocket_home_task/resources/medrocket_colors.dart';
import 'package:medrocket_home_task/widgets/secondary_action_button.dart';
import 'package:medrocket_home_task/widgets/top_titled_button.dart';

class NewDocumentPage extends StatelessWidget {
  const NewDocumentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopTitledButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black, size: 30),
              title: "Новый документ",
            ),
            Expanded(child: SizedBox()),
            SecondaryActionButton(text: "Добавить в медкарту"),
            SizedBox(height: 8),
            ActionButton(text: "Удалить"),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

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
