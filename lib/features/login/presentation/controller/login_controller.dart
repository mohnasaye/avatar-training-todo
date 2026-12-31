import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/di/di.dart';
import 'package:todo/core/local/shared_prefs.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/features/login/data/request/login_request.dart';
import 'package:todo/features/login/domain/usecase/login_usecase.dart';

class LoginController extends GetxController {
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();

  void login() async {
    LoginUsecase loginUsecase = instance<LoginUsecase>();
    SharedPrefs prefs = instance<SharedPrefs>();

    var result = await loginUsecase.execute(
      LoginRequest(mobile: mobile.text, password: password.text),
    );

    result.fold(
      (failure) {
        debugPrint(failure.message);
      },
      (success) {
        prefs.setToken(success.token);
        print(success.token);
      },
    );
  }

  void navigateToRegister() {
    Get.toNamed(Routes.register);
  }
}
