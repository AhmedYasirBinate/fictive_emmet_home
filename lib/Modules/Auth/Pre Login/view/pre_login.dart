import 'dart:io';
import 'package:emmet/Modules/Auth/bloc/models/user_model.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/app_logo.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/terms_privacy_text_widget.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../utils/app_color.dart';
import '../../../../utils/enums.dart';
import '../../bloc/provider/auth_provider.dart';

class PreLogin extends StatefulWidget {
  const PreLogin({Key? key}) : super(key: key);

  @override
  State<PreLogin> createState() => _PreLoginState();
}

class _PreLoginState extends State<PreLogin> {
  UserModel? _userProvider;
  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      is_registration: true,
      child: Column(
        children: [
          //----------------App Logo----------------
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: screeen_padding.screenPadding,
            ),
            child: Column(
              children: [
                SizedBox(height: 0.05.sh),
                AppLogo(),
                SizedBox(height: 0.05.sh),
                CustomText(
                  text: AppStrings.PRE_LOGIN,
                  fontsize: 17.sp,
                  is_alignLeft: false,
                ),
                SizedBox(height: 0.03.sh),
              ],
            ),
          ),

          //----------------Email Button----------------
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: screeen_padding.screenPadding,
                ),
                child: Column(
                  children: [
                    loginEmailButtonWidget(),
                    SizedBox(height: 0.02.sh),

                    //----------------Phone Button----------------
                    loginPhoneButtonWidget(),
                    SizedBox(height: 0.02.sh),
                    //----------------Google Button----------------
                    loginGoogleButtonWidget(),
                    SizedBox(height: 0.02.sh),

                    //----------------Apple Button----------------
                    loginAppleButtonWidget(),
                    SizedBox(height: 0.015.sh),
                  ],
                ),
              ),
            ),
          ),

          //----------------Bottom Text----------------
          const TermsPrivacyTextWidget(),
        ],
      ),
    );
  }

  Widget loginEmailButtonWidget() {
    return CustomButton(
      text: AppStrings.SIGN_IN_WITH_EMAIL_ADDRESS,
      is_shadow: false,
      fontsize: 14.sp,
      textcolor: AppColors.WHITE_COLOR,
      is_spaceBetween: false,
      btnimg: AssetPaths.EMAIL_ICON,
      onclick: () {
        Get.toNamed(
          Paths.LOGIN_SCREEN_ROUTE,
          arguments: AppStrings.SIGN_IN_WITH_EMAIL,
        );
      },
    );
  }

  Widget loginPhoneButtonWidget() {
    return CustomButton(
      text: AppStrings.SIGN_IN_WITH_PHONE_NUMBER,
      is_shadow: false,
      fontsize: 14.sp,
      textcolor: AppColors.BLACK_COLOR,
      is_spaceBetween: false,
      btnimg: AssetPaths.CALL_ICON,
      color: AppColors.WHITE_COLOR,
      onclick: () {
        Get.toNamed(
          Paths.LOGIN_SCREEN_ROUTE,
          arguments: AppStrings.SIGN_IN_WITH_NUMBER,
        );
      },
    );
  }

  Widget loginGoogleButtonWidget() {
    return Consumer<AuthProvider>(
      builder: (context, val, _) {
        if (val.socialState == States.success) {
          val.initState();
          _userProvider = context.read<AuthProvider>().userdata;
          if (_userProvider!.data!.isVerified == 1) {
            if (val.userdata!.data!.userIsProfileComplete == 1) {
              Future.delayed(const Duration(milliseconds: 50)).then(
                (value) =>
                    Get.offNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE),
              );
            } else {
              Future.delayed(const Duration(milliseconds: 50)).then(
                (value) => Get.offNamed(
                  Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
                  arguments: AppStrings.CREATEG_PROFILE,
                ),
              );
            }
          }
          val.initState();
        }
        return val.socialState == States.loading
            ? const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  backgroundColor: AppColors.WHITE_COLOR,
                  color: AppColors.RED_COLOR,
                ),
              ],
            )
            : CustomButton(
              fontsize: 14.sp,
              is_spaceBetween: false,
              textcolor: AppColors.WHITE_COLOR,
              is_shadow: false,
              text: AppStrings.SIGN_IN_WITH_GOOGLE,
              btnimg: AssetPaths.GOOGLE_ICON,
              color: AppColors.RED_COLOR,
              onclick: () {
                // Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
                context.read<AuthProvider>().signInWithGoogle();
              },
            );
      },
    );
  }

  Widget loginAppleButtonWidget() {
    return Platform.isIOS
        ? Consumer<AuthProvider>(
          builder: (context, val, _) {
            if (val.socialAppleState == States.success) {
              val.initState();
              _userProvider = context.read<AuthProvider>().userdata;
              if (_userProvider!.data!.isVerified == 1) {
                if (val.userdata!.data!.userIsProfileComplete == 1) {
                  Future.delayed(const Duration(milliseconds: 50)).then(
                    (value) =>
                        Get.offNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE),
                  );
                } else {
                  Future.delayed(const Duration(milliseconds: 50)).then(
                    (value) => Get.offNamed(
                      Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
                      arguments: AppStrings.CREATEG_PROFILE,
                    ),
                  );
                }
              }
              val.initState();
            }
            return val.socialAppleState == States.loading
                ? const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      backgroundColor: AppColors.WHITE_COLOR,
                      color: AppColors.RED_COLOR,
                    ),
                  ],
                )
                : CustomButton(
                  fontsize: 14.sp,
                  is_spaceBetween: false,
                  is_shadow: false,
                  textcolor: AppColors.WHITE_COLOR,
                  text: AppStrings.SIGN_IN_WITH_APPLE,
                  btnimg: AssetPaths.APPLE_ICON,
                  color: AppColors.BLACK_COLOR,
                  onclick: () {
                    // Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
                    context.read<AuthProvider>().signInWithApple();
                  },
                );
          },
        )
        : const SizedBox.shrink();
  }
}
