import 'package:flutter/material.dart';
import 'package:g3_technical/src/app/themes/app_colors.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../app/constants/global_variables/global_variables.dart';
import '../view_models/splash/splash_vm.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    Get.find<SplashViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "BEE CHEM",
              style: GoogleFonts.poppins(
                fontSize: width * 0.08,
                fontWeight: FontWeight.w800,
                color: AppColors.textColor,
                letterSpacing: 1.2,
              ),
            ),

            SizedBox(height: height * 0.04),

            CircularProgressIndicator(color: AppColors.primaryColor),

            SizedBox(height: height * 0.04),

            Text(
              "Loading...",
              style: GoogleFonts.poppins(color: AppColors.greyColor),
            ),
          ],
        ),
      ),
    );
  }
}
