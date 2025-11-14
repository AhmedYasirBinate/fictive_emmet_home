import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class TermsPrivacyTextWidget extends StatelessWidget {
  const TermsPrivacyTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      width: 1.sw,
      // color: AppColors.BLACK_COLOR.withOpacity(0.3),
      child: Text.rich(
        TextSpan(
            style: TextStyle(color: AppColors.BLACK_COLOR, fontSize: 14.sp),
            text: AppStrings.BY_SIGNING,
            children: [
              TextSpan(
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Get.toNamed(Paths.CONTENT_SCREEN_ROUTE,
              arguments: AppStrings.TERMS_AND_CONDITIONS);
                    },
                  style:  const TextStyle(
                color: AppColors.RED_COLOR,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                decoration:  TextDecoration.underline,
              ),
                  text: AppStrings.TERMS_AND_CONDITIONS),
              const TextSpan(text: AppStrings.AND),
              TextSpan(
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                       Get.toNamed(Paths.CONTENT_SCREEN_ROUTE,
              arguments: AppStrings.PRIVACY_POLICY);
                    },
                  style:  const TextStyle(
                color:  AppColors.RED_COLOR,
                fontWeight:FontWeight.bold,
                fontSize:14,
                decoration: TextDecoration.underline,
              ),
                  text: AppStrings.PRIVACY_POLICY),
            ]),
        textAlign: TextAlign.center,
      ),
    );
  }
}
