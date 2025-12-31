import 'package:flutter/material.dart';
import 'package:g3_technical/src/app/themes/app_colors.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../app/routing/app_routers.dart';
import '../../../../../models/personal_model.dart';
import '../../../../../models/role_model.dart';
import '../../../api_service/personal/personal_api.dart';

class AddPersonalVM extends GetxController {
  final PersonalApi _api = PersonalApi();

  bool isPersonnelLoading = false;
  bool isRoleLoading = false;
  bool isSaving = false;
  bool isActive = true;

  List<PersonnelModel> personnelList = [];
  List<PersonnelModel> filteredList = [];

  List<RoleModel> rolesList = [];
  RoleModel? selectedRole;

  final TextEditingController searchController = TextEditingController();
  final firstNameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final suburbCtrl = TextEditingController();
  final stateCtrl = TextEditingController();
  final postcodeCtrl = TextEditingController();
  final countryCtrl = TextEditingController();
  final contactCtrl = TextEditingController();
  final noteCtrl = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration.zero, () {
      FocusManager.instance.primaryFocus?.unfocus();
    });
    fetchRoles();
    fetchPersonnelList();
  }

  void filterPersonnel(String query) {
    final value = query.trim().toLowerCase();

    if (value.isEmpty) {
      filteredList = personnelList;
    } else {
      filteredList =
          personnelList.where((item) {
            final fullName =
                "${item.firstName} ${item.lastName ?? ''}".toLowerCase();
            return fullName.contains(value);
          }).toList();
    }
    update();
  }

  Future<void> fetchPersonnelList() async {
    try {
      isPersonnelLoading = true;
      update();

      personnelList = await _api.getPersonnelList();
      filteredList = personnelList;
    } catch (e) {
      Get.snackbar("Error", "Failed to load personnel");
    } finally {
      isPersonnelLoading = false;
      update();
    }
  }

  void showConfirmSaveDialog() {
    if (!validateRequiredFields()) return;

    Get.dialog(
      GetBuilder<AddPersonalVM>(
        builder: (controller) {
          return Dialog(
            backgroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_add_alt_1,
                      color: Color(0xFFFFCC00),
                      size: 36,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    "Confirm Save",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Are you sure you want to add this personnel?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: controller.isSaving ? null : Get.back,
                          child: Text(
                            "CANCEL",
                            style: GoogleFonts.poppins(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      Expanded(
                        child: ElevatedButton(
                          onPressed:
                              controller.isSaving
                                  ? null
                                  : () async {
                                    await controller.savePersonnel();
                                  },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFCC00),
                            foregroundColor: Colors.black,
                          ),
                          child:
                              controller.isSaving
                                  ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.black,
                                    ),
                                  )
                                  : Text(
                                    "OK",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      barrierDismissible: false,
    );
  }

  Future<void> savePersonnel() async {
    isSaving = true;
    update();

    final bool success = await _api.addPersonnelDetails(
      firstName: firstNameCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      suburb: suburbCtrl.text.trim(),
      state: stateCtrl.text.trim(),
      postcode: postcodeCtrl.text.trim(),
      country: "Australia",
      contactNumber: contactCtrl.text.trim(),
      latitude: "45.56.56.0",
      longitude: "55.54.32.56",
      roleId: selectedRole!.id,
      status: isActive ? 1 : 0,
    );

    isSaving = false;
    update();

    if (success) {
      await fetchPersonnelList();
      resetForm();

      Get.back();
      Get.offNamed(AppRoutes.personal);
    } else {
      Get.snackbar(
        "Error",
        "Something went wrong",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  Future<void> fetchRoles() async {
    try {
      isRoleLoading = true;
      update();

      rolesList = await _api.getRoles();
    } catch (e) {
      Get.snackbar("Error", "Failed to load roles");
    } finally {
      isRoleLoading = false;
      update();
    }
  }

  void selectRole(RoleModel role) {
    selectedRole = role;
    update();
  }

  void resetForm() {
    firstNameCtrl.clear();
    addressCtrl.clear();
    suburbCtrl.clear();
    stateCtrl.clear();
    postcodeCtrl.clear();
    countryCtrl.clear();
    contactCtrl.clear();
    noteCtrl.clear();
    selectedRole = null;
    isActive = true;
    update();
  }

  void resetFilter() {
    filteredList = List.from(personnelList);
    update();
  }

  bool validateRequiredFields() {
    if (firstNameCtrl.text.trim().isEmpty) {
      _showError("Please enter full name");
      return false;
    }

    if (addressCtrl.text.trim().isEmpty) {
      _showError("Please enter address");
      return false;
    }

    if (suburbCtrl.text.trim().isEmpty) {
      _showError("Please enter suburb");
      return false;
    }

    if (stateCtrl.text.trim().isEmpty) {
      _showError("Please enter state");
      return false;
    }

    if (postcodeCtrl.text.trim().isEmpty) {
      _showError("Please enter postcode");
      return false;
    }

    if (int.tryParse(postcodeCtrl.text.trim()) == null) {
      _showError("Postcode must be numeric");
      return false;
    }

    if (contactCtrl.text.trim().isEmpty) {
      _showError("Please enter contact number");
      return false;
    }

    if (int.tryParse(contactCtrl.text.replaceAll(' ', '')) == null) {
      _showError("Contact number must be numeric");
      return false;
    }

    if (selectedRole == null) {
      _showError("Please select a role");
      return false;
    }

    return true;
  }

  void _showError(String message) {
    Get.snackbar(
      "Validation",
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.amber.shade100,
      colorText: Colors.black,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    firstNameCtrl.dispose();
    addressCtrl.dispose();
    suburbCtrl.dispose();
    stateCtrl.dispose();
    postcodeCtrl.dispose();
    countryCtrl.dispose();
    contactCtrl.dispose();
    noteCtrl.dispose();
    super.onClose();
  }
}
