import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/add_tasks/add_task_controller.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/widgets/text_field.dart';

class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key});

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: ManagerColors.primaryColor,
        iconTheme: const IconThemeData(color: ManagerColors.primaryTextColor),
        title: const Text(
          "Add Task",
          style: TextStyle(color: ManagerColors.primaryTextColor),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GetBuilder<AddTaskController>(
          init: AddTaskController(),
          builder: (controller) {
            return Column(
              children: [
                textField(
                  controller: controller.titleController,
                  hint: "Title",
                  label: "Title",
                ),

                const SizedBox(height: 15),

                textField(
                  controller: controller.descController,
                  hint: "Description",
                  label: "Description",
                  maxLines: 3,
                ),

                const SizedBox(height: 15),

                OutlinedButton.icon(
                  onPressed: controller.onSelectDateTime,
                  icon: Icon(
                    Icons.calendar_month,
                    color: ManagerColors.primaryColor,
                  ),
                  label: Text(
                    controller.selectedDate == null
                        ? "Pick Date & Time"
                        : controller.selectedDate.toString().substring(0, 16),
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 25),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ManagerColors.primaryColor,
                    ),
                    onPressed: () {
                      controller.addTask();
                    },
                    child: const Text(
                      "Save",
                      style: TextStyle(color: ManagerColors.primaryTextColor),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
