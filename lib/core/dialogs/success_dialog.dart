import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_icons.dart';
import '../resources/manager_colors.dart';
import 'custom_dialog.dart';

Widget successDialog({required onPressed, required String message}) {

  return customDialog(
    onPressed: onPressed,
    color: ManagerColors.primaryColor,
    icon: ManagerIcons.check,
    message: message,
  );
}