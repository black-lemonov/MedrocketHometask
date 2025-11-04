import 'package:flutter/material.dart';
import 'package:medrocket_home_task/widgets/action_button.dart';
import 'package:medrocket_home_task/widgets/secondary_action_button.dart';
import 'package:medrocket_home_task/widgets/top_back_button.dart';

class NewDocumentPage extends StatelessWidget {
  const NewDocumentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopBackButton(title: "Новый документ"),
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
