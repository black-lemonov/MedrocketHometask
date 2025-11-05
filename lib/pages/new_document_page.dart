import 'package:flutter/material.dart';
import 'package:medrocket_home_task/resources/medrocket_colors.dart';
import 'package:medrocket_home_task/resources/medrocket_icons.dart';
import 'package:medrocket_home_task/resources/medrocket_images.dart';
import 'package:medrocket_home_task/resources/medrocket_messages.dart';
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
            SizedBox(height: 14),
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: _HospitalVisitWidget(),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: NotificationWidget(text: MedrocketMessages.newDocumentNotification),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: SecondaryActionButton(text: "Добавить в медкарту"),
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: ActionButton(text: "Удалить"),
            ),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _HospitalVisitWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Image.asset(MedrocketImages.newDocument, fit: BoxFit.contain),
        ),
        SizedBox(height: 20),
        Row(
          children: [
            MedrocketIcons.person,
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text("Ирина", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            MedrocketIcons.calendar,
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text.rich(
                TextSpan(
                  text: "22 мая (вт), 16:00\n",
                  style: TextStyle(fontSize: 16),
                  children: [
                    TextSpan(
                      text: "Дата получения документа",
                      style: TextStyle(
                        fontSize: 14,
                        color: MedrocketColors.greyText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            MedrocketIcons.hospital,
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text.rich(
                TextSpan(
                  text: "Клиника «Фомина»\n",
                  style: TextStyle(fontSize: 16),
                  children: [
                    TextSpan(
                      text: "Бульвар Перервинский, д. 4",
                      style: TextStyle(
                        fontSize: 14,
                        color: MedrocketColors.greyText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            MedrocketIcons.doctor,
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text("Стоматолог", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ],
    );
  }
}

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({super.key, required this.text});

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
          child: Text(
            MedrocketMessages.newDocumentNotification,
            style: TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}
