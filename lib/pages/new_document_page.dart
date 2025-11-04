import 'package:flutter/material.dart';
import 'package:medrocket_home_task/widgets/action_button.dart';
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
            ActionButton(text: "Добавить в медкарту"),
            TextButton(onPressed: null, child: Text("Удалить")),
          ],
        ),
      ),
    );
  }
}
