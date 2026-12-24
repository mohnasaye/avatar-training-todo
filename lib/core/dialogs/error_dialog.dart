import 'package:flutter/material.dart';
import 'package:todo/core/dialogs/custom_dialog.dart';
import 'package:todo/core/resources/manager_icons.dart';
import '../resources/manager_colors.dart';

Widget errorDialog({required onPressed, required String message}) {
  return customDialog(
    onPressed: onPressed,
    color: ManagerColors.red,
    icon: ManagerIcons.failed,
    message: message,
  );
}
