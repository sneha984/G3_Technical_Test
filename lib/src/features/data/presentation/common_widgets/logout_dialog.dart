import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/network/api_client.dart';
import '../../../../app/routing/app_routers.dart';

Future<void> logout() async {
  Get.defaultDialog(
    titlePadding: EdgeInsets.all(10),
    title: "Logout",
    middleText: "Are you sure you want to logout?",
    textConfirm: "Logout",
    textCancel: "Cancel",
    confirmTextColor: Colors.white,
    backgroundColor: Colors.white,
    buttonColor: Colors.amber,
    titleStyle: GoogleFonts.poppins(color: Colors.amber),
    cancelTextColor: Colors.amber,
    onConfirm: () async {
      final prefs = await SharedPreferences.getInstance();

      await prefs.clear();

      ApiClient.clearAuthToken();

      Get.offAllNamed(AppRoutes.login);
    },
  );
}
