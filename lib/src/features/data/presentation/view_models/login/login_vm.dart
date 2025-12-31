import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app/routing/app_routers.dart';
import '../../../api_service/login/login_api.dart';

class LoginViewModel extends GetxController {
  final LoginApi _loginApi = LoginApi();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var rememberMe = true.obs;
  var isLoading = false.obs;

  bool validateInputs() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar("Invalid Email", "Please enter a valid email address");
      return false;
    }

    if (password.length < 6) {
      Get.snackbar(
        "Invalid Password",
        "Password must be at least 6 characters",
      );
      return false;
    }

    return true;
  }

  Future<void> login() async {
    if (!validateInputs()) return;

    try {
      isLoading.value = true;

      final result = await _loginApi.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (result["success"] == true) {
        Get.offAllNamed(AppRoutes.personal);
      } else {
        Get.snackbar("Login Failed", result["message"]);
      }
    } catch (e) {
      Get.snackbar("Login Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
