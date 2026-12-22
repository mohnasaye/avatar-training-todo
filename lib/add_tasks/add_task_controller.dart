import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:get/get.dart';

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
}
