import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../app/network/api_client.dart';
import '../../../../../app/routing/app_routers.dart';

class SplashViewModel extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    if (token != null && token.isNotEmpty) {
      await ApiClient.setAuthToken(token);

      Get.offAllNamed(AppRoutes.personal);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
