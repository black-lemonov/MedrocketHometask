import 'package:flutter/material.dart';
import 'package:medrocket_home_task/resources/medrocket_colors.dart';
import 'package:medrocket_home_task/resources/medrocket_icons.dart';
import 'package:medrocket_home_task/resources/medrocket_images.dart';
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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: HospitalVisitWidget(),
              ),
            ),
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

class HospitalVisitWidget extends StatelessWidget {
  const HospitalVisitWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(MedrocketImages.newDocument),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("22 мая (вт), 16:00", style: TextStyle(fontSize: 16)),
                  Text("Дата получения документа", style: TextStyle(fontSize: 14, color: MedrocketColors.greyText)),
                ],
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Клиника «Фомина»", style: TextStyle(fontSize: 16)),
                  Text("Бульвар Перервинский, д. 4", style: TextStyle(fontSize: 14, color: MedrocketColors.greyText)),
                ],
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
