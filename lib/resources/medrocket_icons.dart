import 'package:flutter/material.dart';
import 'package:medrocket_home_task/resources/medrocket_colors.dart';

class MedrocketIcons {
  MedrocketIcons._();

  static const backArrow = Icon(
    Icons.arrow_back,
    color: MedrocketColors.blackIcon,
    size: 30,
  );

  static const person = Icon(
    Icons.person,
    color: MedrocketColors.darkGreyIcon,
    size: 30,
  );
  static const calendar = Icon(
    Icons.calendar_today_outlined,
    color: MedrocketColors.darkGreyIcon,
    size: 30,
  );
  static const hospital = Icon(
    Icons.apartment_outlined,
    color: MedrocketColors.darkGreyIcon,
    size: 30,
  );
  static const doctor = Icon(
    Icons.medical_services_outlined,
    color: MedrocketColors.darkGreyIcon,
    size: 30,
  );
  static const info = Icon(
    Icons.info_outline,
    color: MedrocketColors.deepBeige,
    size: 70,
  );
}
