import 'dart:developer';

import 'package:emmet/Modules/Auth/login/widgets/sign_in_form.dart';
import 'package:emmet/Modules/Auth/login/widgets/sign_in_with_phone_form.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/app_logo.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LogIn extends StatefulWidget {
  const LogIn({Key? key}) : super(key: key);

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        AppConstant.is_agent = false;
        Get.back();
      },
      is_registration: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: SingleChildScrollView(
          child: Column(children: [
            //----------------App Logo----------------
            SizedBox(
              height: 0.05.sh,
            ),
            AppLogo(),
            SizedBox(
              height: 0.05.sh,
            ),
            CustomText(
              text: Get.arguments,
              is_alignLeft: false,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 0.02.sh),
            //----------------Form----------------
            Get.arguments == AppStrings.SIGN_IN_WITH_NUMBER
                ? SignInWithPhoneFormWidget()
                : const SignInForm(),
            SizedBox(height: 10.h),
          ]),
        ),
      ),
    );
  }
}
