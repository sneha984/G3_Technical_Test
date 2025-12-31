import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:g3_technical/src/app/constants/image_constants.dart';
import 'package:g3_technical/src/app/routing/app_routers.dart';
import 'package:g3_technical/src/app/themes/app_colors.dart';
import 'package:g3_technical/src/features/data/presentation/screens/personal/widgets/personnal_list_shimmer.dart';
import 'package:g3_technical/src/features/data/presentation/view_models/personal/personal_vm.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../app/constants/global_variables/global_variables.dart';
import '../../common_widgets/logout_dialog.dart';

class PersonalListScreen extends StatelessWidget {
  const PersonalListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      floatingActionButton: SizedBox(
        height: width * 0.16,
        width: width * 0.16,
        child: FloatingActionButton(
          backgroundColor: AppColors.floatingButtonColor,
          shape: CircleBorder(),
          onPressed: () {
            Get.toNamed(AppRoutes.addPersonal);
          },
          child: Icon(
            Icons.add,
            size: width * 0.09,
            color: AppColors.textColor,
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Column(
          children: [
            SizedBox(
              height: height * 0.25,
              child: Stack(
                children: [
                  Container(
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
                            _topIcon(ImageConstants.menuGrid, width),
                            Tooltip(
                              triggerMode: TooltipTriggerMode.manual,

                              message: "Logout",
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              textStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                              verticalOffset: 24,
                              child: GestureDetector(
                                onTap: logout,
                                child: _topIcon(
                                  ImageConstants.personFill,
                                  width,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.025),
                        Text(
                          "Personnel Details List",
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.065,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.01,
              ),
              child: GetBuilder<AddPersonalVM>(
                // init: AddPersonalVM(),
                builder: (vm) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: height * 0.065,
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: TextField(
                            autofocus: false,
                            cursorColor: AppColors.textColor,
                            cursorHeight: height * 0.024,
                            controller: vm.searchController,
                            decoration: InputDecoration(
                              hintText: "Search by name...",
                              hintStyle: GoogleFonts.poppins(
                                color: AppColors.searchText,
                                fontSize: width * 0.036,
                              ),
                              suffixIcon:
                                  vm.searchController.text.isNotEmpty
                                      ? IconButton(
                                        icon: const Icon(
                                          Icons.clear,
                                          size: 20,
                                          color: Colors.grey,
                                        ),
                                        onPressed: () {
                                          vm.searchController.clear();
                                          vm.resetFilter();
                                        },
                                      )
                                      : null,

                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.03),
                      GestureDetector(
                        onTap: () {
                          vm.filterPersonnel(vm.searchController.text.trim());
                        },
                        child: Container(
                          height: height * 0.065,
                          width: height * 0.065,
                          decoration: BoxDecoration(
                            color: AppColors.floatingButtonColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              "GO",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Expanded(
              child: GetBuilder<AddPersonalVM>(
                builder: (vm) {
                  if (vm.isPersonnelLoading) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 20,
                      ),
                      child: PersonnelCardShimmer(),
                    );
                  }

                  if (vm.filteredList.isEmpty) {
                    return const Center(child: Text("No personnel found"));
                  }

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.05,
                      vertical: height * 0.02,
                    ),
                    itemCount: vm.filteredList.length,
                    itemBuilder: (context, index) {
                      final item = vm.filteredList[index];

                      return _personnelCard(
                        w: width,
                        h: height,
                        name: "${item.firstName} ${item.lastName ?? ''}",
                        phone: item.contactNumber,
                        role:
                            item.roles.isNotEmpty ? item.roles.first.role : "-",
                        address:
                            "${item.address}, ${item.suburb ?? ''}, ${item.state ?? ''}, ${item.country ?? ''}",
                        isActive: item.status == 1,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _personnelCard({
    required double w,
    required double h,
    required String name,
    required String phone,
    required String role,
    required String address,
    bool isActive = true,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: h * 0.02),
      padding: EdgeInsets.all(w * 0.04),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Yellow Icon Circle
              Container(
                height: w * 0.13,
                width: w * 0.13,
                decoration: BoxDecoration(
                  color: AppColors.floatingButtonColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.group, color: Colors.black54, size: w * 0.07),
              ),
              SizedBox(width: w * 0.03),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: w * 0.042,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(left: width * 0.03),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.027,
                              vertical: height * 0.003,
                            ),

                            decoration: BoxDecoration(
                              color:
                                  isActive
                                      ? AppColors.activeColor
                                      : AppColors.inActiveColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isActive ? Colors.green : Colors.red,
                                width: 0.7,
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 3,
                                  backgroundColor:
                                      isActive ? Colors.green : Colors.red,
                                ),
                                SizedBox(width: width * 0.01),
                                Text(
                                  isActive ? "Active" : "Inactive",
                                  style: GoogleFonts.poppins(
                                    color: isActive ? Colors.green : Colors.red,
                                    fontSize: w * 0.03,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.005),
                    // Phone and Role
                    Row(
                      children: [
                        Icon(
                          Icons.phone_in_talk_outlined,
                          size: w * 0.04,
                          color: Colors.grey,
                        ),
                        SizedBox(width: width * 0.01),
                        Text(
                          phone,
                          style: GoogleFonts.poppins(
                            color: AppColors.subTextColor,
                            fontSize: w * 0.028,
                          ),
                        ),
                        SizedBox(width: width * 0.01),
                        Text(
                          "•",
                          style: GoogleFonts.poppins(
                            color: AppColors.greyColor,
                          ),
                        ),
                        SizedBox(width: width * 0.01),
                        Icon(
                          Icons.person_outline,
                          size: w * 0.04,
                          color: Colors.grey,
                        ),
                        SizedBox(width: width * 0.01),
                        Text(
                          role,
                          style: GoogleFonts.poppins(
                            color: AppColors.subTextColor,
                            fontSize: w * 0.028,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.003),
            child: Divider(color: AppColors.dividerColor, thickness: 1),
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: w * 0.05,
                color: Colors.grey[600],
              ),
              SizedBox(width: width * 0.01),
              Expanded(
                child: Text(
                  address,
                  style: GoogleFonts.poppins(
                    color: AppColors.subTextColor,
                    fontSize: w * 0.03,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _topIcon(String icon, double w) {
    return Container(
      padding: EdgeInsets.all(w * 0.029),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(icon, width: w * 0.05),
    );
  }
}
