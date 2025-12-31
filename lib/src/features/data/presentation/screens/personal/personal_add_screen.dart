import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:g3_technical/src/app/constants/image_constants.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../app/constants/global_variables/global_variables.dart';
import '../../../../../app/themes/app_colors.dart';
import '../../view_models/personal/personal_vm.dart';

class PersonalAddScreen extends StatelessWidget {
  const PersonalAddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPersonalVM>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: height * 0.25,
                    width: width,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(ImageConstants.personalDetails),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: height * 0.08,
                    left: width * 0.05,
                    right: width * 0.05,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _topCircleButton(ImageConstants.menuGrid, width),
                            _topCircleButton(ImageConstants.personFill, width),
                          ],
                        ),
                        SizedBox(height: height * 0.026),
                        Text(
                          "Personnel Details",
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.065,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Full name", width),
                        _customTextField(
                          hint: "Please type",
                          width: width,
                          height: height,
                          controller: controller.firstNameCtrl,
                        ),

                        _buildLabel("Address", width),
                        _customTextField(
                          hint: "Please type",
                          width: width,
                          height: height,
                          prefix: ImageConstants.location,
                          suffix: ImageConstants.target,
                          controller: controller.addressCtrl,
                        ),

                        _buildLabel("Suburb", width),
                        _customTextField(
                          hint: "Please type",
                          width: width,
                          height: height,
                          controller: controller.suburbCtrl,
                        ),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel("State", width),
                                  _customTextField(
                                    hint: "Please type",
                                    width: width,
                                    height: height,
                                    controller: controller.stateCtrl,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: width * 0.04),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel("Post code", width),
                                  _customTextField(
                                    hint: "Please type",
                                    width: width,
                                    height: height,
                                    controller: controller.postcodeCtrl,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        _buildLabel("Contact number", width),
                        _customTextField(
                          hint: "Please type",
                          width: width,
                          height: height,
                          controller: controller.contactCtrl,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            // LengthLimitingTextInputFormatter(10),
                          ],
                        ),

                        _buildLabel("Role", width),

                        if (controller.isRoleLoading)
                          const Center(child: CircularProgressIndicator())
                        else if (controller.rolesList.isEmpty)
                          const Text("No roles found")
                        else
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.02),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children:
                                  controller.rolesList.map((role) {
                                    return _roleRow(
                                      role.role,
                                      controller.selectedRole?.id == role.id,
                                      (_) => controller.selectRole(role),
                                    );
                                  }).toList(),
                            ),
                          ),

                        _buildLabel("Additional Notes", width),
                        _notesField(
                          hint: "Please type",
                          w: width,
                          h: height,
                          controller: controller.noteCtrl,
                        ),

                        SizedBox(height: height * 0.02),

                        _statusField(
                          width: width,
                          height: height,
                          value: controller.isActive,
                          onChanged: (val) {
                            controller.isActive = val;
                            controller.update();
                          },
                        ),

                        SizedBox(height: height * 0.04),

                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  controller.resetForm();
                                  Get.back();
                                },
                                child: _actionButton(
                                  "CANCEL",
                                  const Color(0xFFD9D9D9),
                                  Colors.black,
                                  width,
                                  height,
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.07),

                            Expanded(
                              child: GestureDetector(
                                onTap: controller.showConfirmSaveDialog,
                                child: _actionButton(
                                  "SAVE",
                                  const Color(0xFFFFCC00),
                                  Colors.black,
                                  width,
                                  height,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: height * 0.05),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget _roleRow(String title, bool val, Function(bool?) onChg) {
    return InkWell(
      onTap: () => onChg(!val),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
        child: Row(
          children: [
            Transform.scale(
              scale: 0.9,
              child: Checkbox(
                visualDensity: VisualDensity.compact,
                value: val,
                onChanged: onChg,
                activeColor: Colors.black,
                checkColor: Colors.white,
                side: const BorderSide(color: Colors.grey),
              ),
            ),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.black87,

                fontSize: width * 0.032,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _topCircleButton(String icon, double w) {
    return Container(
      padding: EdgeInsets.all(w * 0.029),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(icon, width: w * 0.05),
    );
  }

  static Widget _buildLabel(String text, double w) {
    return Padding(
      padding: EdgeInsets.only(top: height * 0.02, bottom: height * 0.007),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: w * 0.036,
        ),
      ),
    );
  }

  static Widget _statusField({
    required double width,
    required double height,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      height: height * 0.065,
      padding: const EdgeInsets.only(left: 20, right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Status",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: const Color(0xFF4CAF50),
          ),
        ],
      ),
    );
  }

  static Widget _actionButton(
    String label,
    Color color,
    Color textColor,
    double width,
    double height,
  ) {
    return Container(
      height: height * 0.06,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: width * 0.04,
            color: textColor,
          ),
        ),
      ),
    );
  }

  static Widget _customTextField({
    required String hint,
    required double width,
    required double height,
    TextEditingController? controller,
    String? prefix,
    String? suffix,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Container(
      height: height * 0.065,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        cursorColor: Colors.black,
        cursorHeight: height * 0.026,
        decoration: InputDecoration(
          prefixIcon:
              prefix != null
                  ? Padding(
                    padding: EdgeInsets.all(width * 0.034),
                    child: SvgPicture.asset(
                      prefix,
                      color: Color(0xff6f6a6a),
                      width: width * 0.01,
                      height: width * 0.03,
                    ),
                  )
                  : null,
          suffixIcon:
              suffix != null
                  ? Padding(
                    padding: EdgeInsets.only(
                      top: height * 0.017,
                      bottom: height * 0.017,
                    ),
                    child: SvgPicture.asset(
                      suffix,
                      color: Color(0xff6f6a6a),
                      width: width * 0.01,
                      height: width * 0.03,
                    ),
                  )
                  : null,
          hintText: hint,
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: width * 0.036,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
        ),
      ),
    );
  }

  static Widget _notesField({
    TextEditingController? controller,

    required String hint,
    required double w,
    required double h,
  }) {
    return Column(
      children: [
        Container(
          height: h * 0.15,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: TextField(
            controller: controller,

            maxLines: null,
            expands: true,
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              hintStyle: GoogleFonts.poppins(
                color: Colors.grey,
                fontSize: width * 0.036,
                fontWeight: FontWeight.w500,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),
        SizedBox(height: height * 0.002),
        Align(
          alignment: Alignment.topRight,
          child: Text(
            "0/500",
            style: GoogleFonts.poppins(
              color: Colors.grey,
              fontSize: width * 0.03,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
