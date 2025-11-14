import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Modules/Home%20Module/Home/view/saved_videos_list.dart';
import 'package:emmet/Modules/Profile/widget/profile_picture_widget.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_app_existing_dialog.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/text_fields/custom_text_field.dart';
import '../../../utils/enums.dart';
import '../../../utils/validation.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  List<VoidCallback> _onTapList = [];
  AuthProvider? authProvider;
  TextEditingController referral = TextEditingController();
  bool border_color =
      Get.arguments == AppStrings.CREATEG_PROFILE ? false : true;
  bool fill_color = Get.arguments == AppStrings.CREATEG_PROFILE ? false : true;
  @override
  void initState() {
    // TODO: implement initState
    authProvider = context.read<AuthProvider>();
    super.initState();
    print(AppConstant.is_agent);
    _onTapList =
        AppConstant.is_agent
            ? [_onTapHome, _onTapMyclients, _onTapterm, _onTapprivacy]
            : [
              _onTapHome,
              _onTapSavedVideos,
              _onTapGroups,
              _onTapterm,
              _onTapprivacy,
            ];
  }

  @override
  Widget build(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(35),
        bottomRight: Radius.circular(35),
      ),
      child: Drawer(
        backgroundColor: AppColors.RED_COLOR,
        // width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.h),
              _crossIcon(),
              // SizedBox(height: 5.h),
              _userDetail(),
              SizedBox(height: 25.h),
              // home(),
              _menuListWidget(context: context),
              SizedBox(height: 35.h),

              AppConstant.is_agent
                  ? const SizedBox.shrink()
                  : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Expanded(child: addReferralField()),
                        const SizedBox(width: 10),
                        add_referrealButton(),
                      ],
                    ),
                  ),
              SizedBox(height: 35.h),
              logout_btn(),
              // Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget addReferralField() {
    return CustomTextField(
      lines: 1,
      border_radius: 10,
      label: "Referral",
      hint: border_color ? "Referral" : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(275)],
      controller: referral,
      validator: (value) {
        return FieldValidator.validateEmpty(label: "Referral", value: value!);
      },
    );
  }

  Widget add_referrealButton() {
    return Consumer<CoreProvider>(
      builder: (context, val, _) {
        if (val.addReferralState == States.success) {
          Future.delayed(const Duration(milliseconds: 50)).then((value) {
            Get.back();
            val.initState();
            authProvider?.userdata?.data?.referralCode = referral.text;
            Toast_Message(toastmsg: "Referral Added Successfully");
            referral.text = "";
          });
        }
        return val.addReferralState == States.loading
            ? const CircularProgressIndicator(
              backgroundColor: AppColors.WHITE_COLOR,
              color: AppColors.RED_COLOR,
            )
            : GestureDetector(
              onTap: () {
                // Get.back();
                if (referral.text.trim().isNotEmpty) {
                  val.addReferrral({"invitation_code": referral.text});
                } else {
                  Utils.showToast(message: "Referral field can't be empty");
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                width: 50,
                decoration: BoxDecoration(
                  color: AppColors.BLACK_COLOR,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: CustomText(
                        text: "ADD",
                        color: AppColors.WHITE_COLOR,
                      ),
                    ),
                  ],
                ),
              ),
            );
      },
    );

    // CustomButton(
    //   onclick: () {
    //     showDialog(
    //       context: context,
    //       builder: (context) {
    //         return CustomAppExitDialog(
    //           text2: "Do you want to logout? ",
    //           ontap: () {
    //             AppConstant.is_phone = false;
    //             Get.offAllNamed(Paths.PRE_LOGIN_SCREEN_ROUTE);
    //           },
    //         );
    //       },
    //     );
    //   },
    //   text: AppStrings.LOGOUT,
    //   color: AppColors.BLACK_COLOR,
    //   textcolor: AppColors.WHITE_COLOR,
    //   btnimg: AssetPaths.LOGOUT_ICON,
    //   is_spaceBetween: false,
    // );
  }

  Widget logout_btn() {
    return Consumer<AuthProvider>(
      builder: (context, val, _) {
        if (val.logoutState == States.success) {
          Future.delayed(const Duration(milliseconds: 50)).then((value) {
            AppConstant.is_agent = false;
            Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
            Toast_Message(toastmsg: "Logout Successfully");
          });
          val.initState();
        }
        return val.logoutState == States.loading
            ? Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: const CircularProgressIndicator(
                backgroundColor: AppColors.WHITE_COLOR,
                color: AppColors.RED_COLOR,
              ),
            )
            : GestureDetector(
              onTap: () {
                // Get.back();
                showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context) {
                    return CustomAppExitDialog(
                      text2: AppStrings.LOGOUT,
                      message: AppStrings.DO_YOU_WANT_TO_LOGOUT,
                      showProgressBar:
                          val.logoutState == States.loading ? true : false,
                      ontap: () {
                        Get.back();
                        val.logout();
                      },
                    );
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: const BoxDecoration(
                  color: AppColors.BLACK_COLOR,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: 20.w),
                    Image.asset(
                      AssetPaths.LOGOUT_ICON,
                      color: AppColors.WHITE_COLOR,
                      scale: 4,
                    ),
                    CustomText(
                      text: AppStrings.LOGOUT,
                      color: AppColors.WHITE_COLOR,
                    ),
                    SizedBox(width: 40.w),
                  ],
                ),
              ),
            );
      },
    );

    // CustomButton(
    //   onclick: () {
    //     showDialog(
    //       context: context,
    //       builder: (context) {
    //         return CustomAppExitDialog(
    //           text2: "Do you want to logout? ",
    //           ontap: () {
    //             AppConstant.is_phone = false;
    //             Get.offAllNamed(Paths.PRE_LOGIN_SCREEN_ROUTE);
    //           },
    //         );
    //       },
    //     );
    //   },
    //   text: AppStrings.LOGOUT,
    //   color: AppColors.BLACK_COLOR,
    //   textcolor: AppColors.WHITE_COLOR,
    //   btnimg: AssetPaths.LOGOUT_ICON,
    //   is_spaceBetween: false,
    // );
  }

  Widget _crossIcon() {
    return Align(
      alignment: Alignment.topRight,
      child: InkWell(
        onTap: () {
          Get.back();
          FocusScope.of(context).unfocus();
        },
        child: Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: Image.asset(AssetPaths.CROSS_ICON, scale: 6),
        ),
      ),
    );
  }

  Widget _userDetail() {
    return Column(
      children: [
        SizedBox(height: 10.h),
        _userProfile(),
        SizedBox(height: 10.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_userName(), _userEmail()],
        ),
      ],
    );
  }

  Widget _userProfile() {
    return ProfilePictureWidget(
      borderWidth: 3,
      is_pickImage: false,
      // profileImageUrl: authProvider?.userdata?.data?.userImage,
      assetPath: AssetPaths.USER_IMAGE,
      borderColor: AppColors.WHITE_COLOR,
      size: 90,
    );
  }

  Widget _userName() {
    return CustomText(
      text:
          "${authProvider?.userdata?.data?.firstName ?? ""} ${authProvider?.userdata?.data?.lastName ?? ""}",
      is_alignLeft: false,
      fontsize: 14.sp,
      color: AppColors.WHITE_COLOR,
      fontWeight: FontWeight.bold,
    );
  }

  Widget _userEmail() {
    return CustomText(
      text: authProvider?.userdata?.data?.email ?? "",
      is_alignLeft: false,
      fontsize: 11.sp,
      color: AppColors.WHITE_COLOR,
    );
  }

  Widget _divider() {
    return Divider(
      color: AppColors.WHITE_COLOR,
      indent: 20.w,
      endIndent: 20.w,
      thickness: 1.5,
    );
  }

  Widget _menuListWidget({required BuildContext context}) {
    return ListView.builder(
      itemCount:
          AppConstant.is_agent
              ? AppStrings.DRAWER_TITLE_LIST.length
              : AppStrings.CLIENT_DRAWER_TITLE_LIST.length,
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemBuilder: (BuildContext ctxt, int index) {
        return menuListTile(
          context: context,
          index: index,
          imagePath:
              AppConstant.is_agent
                  ? AppStrings.DRAWER_ICONS_LIST[index]
                  : AppStrings.CLIENT_DRAWER_ICONS_LIST[index],
          title:
              AppConstant.is_agent
                  ? AppStrings.DRAWER_TITLE_LIST[index]
                  : AppStrings.CLIENT_DRAWER_TITLE_LIST[index],
          onTap: _onTapList[index],
        );
      },
    );
  }

  Widget menuListTile({
    required BuildContext context,
    required int index,
    required String imagePath,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(left: 20.w, top: 3.h, bottom: 3.h),
        margin: EdgeInsets.only(top: 5.h, right: 26.w),
        child: Row(
          children: [_trailingImage(imagePath: imagePath), _title(text: title)],
        ),
      ),
    );
  }

  Widget _trailingImage({String? imagePath}) {
    return Image.asset(
      imagePath!,
      width: 40.w,
      scale: 3.sp,
      color: AppColors.WHITE_COLOR,
    );
  }

  Widget _title({String? text}) {
    return CustomText(
      text: text,
      color: AppColors.WHITE_COLOR,
      fontsize: 14.sp,
      fontWeight: FontWeight.w500,
      maxLines: 1,
    );
  }

  Widget home() {
    return GestureDetector(
      onTap: () {
        Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
          color: AppColors.RED_COLOR,
          boxShadow: [
            BoxShadow(
              color: AppColors.BLACK_COLOR.withOpacity(0.15),
              blurRadius: 10.0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                AssetPaths.HOME_ICON,
                scale: 3.5.sp,
                color: AppColors.WHITE_COLOR,
              ),
              SizedBox(width: 15.w),
              CustomText(
                text: AppStrings.HOME,
                color: AppColors.WHITE_COLOR,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onTapHome() {
    Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
  }

  void _onTapSavedVideos() {
    // Get.toNamed(Paths.FILTER_SEARCH_SCREEN_ROUTE,
    //     arguments: AppStrings.SAVED_VIDEO);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SavedVideosListScreen()),
    );
  }

  void _onTapMyclients() {
    Get.toNamed(Paths.MY_CLIENTS_SCREEN_ROUTE);
  }

  void _onTapterm() {
    Get.toNamed(
      Paths.CONTENT_SCREEN_ROUTE,
      arguments: AppStrings.TERMS_AND_CONDITIONS,
    );
  }

  void _onTapprivacy() {
    Get.toNamed(
      Paths.CONTENT_SCREEN_ROUTE,
      arguments: AppStrings.PRIVACY_POLICY,
    );
  }

  void _onTapGroups() {
    Get.toNamed(Paths.GROUP_SCREEN_ROUTE);
  }
  // void _onTapsubscription() {
  //   Get.toNamed(Paths.SUBSCRIPTION_SCREEN_ROUTE,arguments: false);
  // }

  // void _onTapTransaction() {
  //   Get.toNamed(Paths.TRANSACTION_LOG_SCREEN_ROUTE);
  // }

  // void _onTapReminders() {
  //   Get.toNamed(Paths.REMINDER_SCREEN_ROUTE);
  // }
}
