import 'package:get/get.dart';
import 'package:todo/core/models/task_model.dart';

class TasksController extends GetxController {
  List<TaskModel> tasks = [
    TaskModel(
      title: "my first task",
      description: "This is the first task",
      dateTime: DateTime.now(),
    ),
    TaskModel(
      title: "my first task2",
      description: "This is the first task2",
      dateTime: DateTime.now(),
    ),
    TaskModel(
      title: "my first task3",
      description: "This is the first task3",
      dateTime: DateTime.now(),
    ),
    TaskModel(
      title: "my first task4",
      description: "This is the first task4",
      dateTime: DateTime.now(),
    ),
  ];
}
