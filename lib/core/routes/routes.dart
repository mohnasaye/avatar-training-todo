import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/features/add_tasks/add_task_view.dart';
import 'package:todo/features/login/domain/di/di.dart';
import 'package:todo/features/login/presentation/controller/login_controller.dart';
import 'package:todo/features/login/presentation/view/login_view.dart';
import 'package:todo/features/register/presentation/view/register_view.dart';

class Routes {
  static const String login = "/login";
  static const String register = "/register";
  static const String addTask = "/addTask";
  static const String tasks = "/tasks";
}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.login:
        initLoginRequest();
        Get.put(LoginController());
        return MaterialPageRoute(builder: (_) => LoginView());
      case Routes.register:
        return MaterialPageRoute(builder: (_) => RegisterView());
      case Routes.addTask:
        return MaterialPageRoute(builder: (_) => AddTaskView());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No route found"))),
        );
    }
  }
}
