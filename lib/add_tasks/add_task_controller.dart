import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:get/get.dart';
import 'package:todo/core/resources/manager_strings.dart';

import '../core/dialogs/error_dialog.dart';
import '../core/dialogs/success_dialog.dart';

class AddTaskController extends GetxController {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  DateTime? selectedDate;

  onSelectDateTime() {
    DatePicker.showDateTimePicker(
      Get.context!,
      showTitleActions: true,
      minTime: DateTime.now(),
      onConfirm: (date) {
        selectedDate = date;
        update();
      },
    );
  }

  void addTask() {
    BuildContext context = Get.context!;
    if (titleController.text.trim().isEmpty) {
      showDialog(
        context: context,
        builder: (context) {
          return errorDialog(
            onPressed: () {
              Get.back();
            },
            message: ManagerStrings.someFieldsRequired,
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return successDialog(
            onPressed: () {
              Get.back();
            },
            message: ManagerStrings.thanksAddingTask,
          );
        },
      );
    }
  }
}
