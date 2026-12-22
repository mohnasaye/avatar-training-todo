import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/add_tasks/add_task_view.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/tasks/tasks_controller.dart';

class TasksView extends StatelessWidget {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: ManagerColors.primaryColor,
        title: Text(("Tasks View"), style: TextStyle(color: ManagerColors.primaryTextColor)),
      ),
      body: GetBuilder(
        init: TasksController(),
        builder: (controller) {
          return ListView.builder(
            itemCount: controller.tasks.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  title: Text(controller.tasks[index].title),
                  subtitle: Text(controller.tasks[index].description),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: ManagerColors.primaryColor,)
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ManagerColors.primaryColor,
        onPressed: () {
          Get.to(AddTaskView());
        },
        child: Icon(Icons.add, color: ManagerColors.primaryTextColor),
      ),
    );
  }
}


// List of tasks as List View, 