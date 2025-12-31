import 'package:flutter/material.dart';
import 'package:g3_technical/src/app/constants/image_constants.dart';
import 'package:g3_technical/src/app/themes/app_colors.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../app/constants/global_variables/global_variables.dart';
import '../../view_models/login/login_vm.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginViewModel controller = Get.put(LoginViewModel());
  bool rememberMe = true;
  bool obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                ImageConstants.loginBackground,
                fit: BoxFit.fitWidth,
                width: size.width,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: height * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.115),
                  Image.asset(ImageConstants.vector, height: height * 0.07),
                  SizedBox(height: height * 0.021),
                  Text(
                    "BEE CHEM",
                    style: GoogleFonts.poppins(
                      fontSize: width * 0.08,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: height * 0.1),
                  Text(
                    "Welcome Back!",
                    style: GoogleFonts.poppins(
                      fontSize: width * 0.075,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: height * 0.001),
                  Text(
                    "Login to your account",
                    style: GoogleFonts.poppins(
                      fontSize: width * 0.0334,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: height * 0.046),
                  _inputField(
                    hint: "Email address",
                    icon: Icons.email_outlined,
                    controller: controller.emailController,
                    suffix: SizedBox.shrink(),
                  ),
                  SizedBox(height: height * 0.035),
                  _inputField(
                    hint: "Password",
                    icon: Icons.lock_outline,
                    isPassword: true,
                    controller: controller.passwordController,
                    obscureText: obscurePassword,
                    suffix: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey[700],
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Obx(
                            () => Checkbox(
                              value: controller.rememberMe.value,
                              activeColor: AppColors.buttonColors,
                              onChanged: (value) {
                                controller.rememberMe.value = value!;
                              },
                            ),
                          ),
                          Text(
                            "Remember me",
                            style: GoogleFonts.poppins(
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "FORGOT PASSWORD?",
                        style: GoogleFonts.poppins(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: width * 0.03,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.046),

                  Obx(
                    () => GestureDetector(
                      onTap:
                          controller.isLoading.value
                              ? null
                              : () {
                                controller.login();
                              },
                      child: Container(
                        width: double.infinity,
                        height: height * 0.06,
                        decoration: BoxDecoration(
                          color: AppColors.buttonColors,
                          borderRadius: BorderRadius.circular(width * 0.09),
                        ),
                        child: Center(
                          child:
                              controller.isLoading.value
                                  ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                  : Text(
                                    "LOGIN",
                                    style: GoogleFonts.poppins(
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.035),

                  Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          "OR",
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),

                  SizedBox(height: height * 0.03),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account? ",
                        style: GoogleFonts.poppins(
                          fontSize: width * 0.034,
                          color: AppColors.textColor,
                        ),
                      ),
                      Text(
                        "REGISTER",
                        style: GoogleFonts.poppins(
                          fontSize: width * 0.034,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: height * 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
    bool obscureText = false,
    Widget? suffix,
  }) {
    double fieldHeight = height * 0.064;
    double iconSize = width * 0.167;

    return Stack(
      alignment: Alignment.centerLeft,
      clipBehavior: Clip.none,
      children: [
        Container(
          height: fieldHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(fieldHeight / 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            cursorColor: AppColors.textColor,
            controller: controller,
            obscureText: isPassword ? obscureText : false,
            textAlignVertical: TextAlignVertical.center,
            style: GoogleFonts.poppins(
              color: AppColors.textColor,
              fontSize: width * 0.034,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.poppins(
                color: AppColors.textFormField,
                fontSize: width * 0.039,
                fontWeight: FontWeight.w500,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.only(left: iconSize + 10, right: 2),

              suffixIcon: suffix,
            ),
          ),
        ),

        Positioned(
          left: 0,
          child: Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: AppColors.iconColors, size: width * 0.061),
          ),
        ),
      ],
    );
  }
}
