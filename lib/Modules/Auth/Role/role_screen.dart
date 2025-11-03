import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/app_logo.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      is_registration: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: SingleChildScrollView(
          child: Column(children: [
            //----------------App Logo----------------
            SizedBox(
              height: 0.03.sh,
            ),
            AppLogo(),
            SizedBox(
              height: 0.04.sh,
            ),
            CustomText(
              text: AppStrings.PLEASE_SELECT_YOUR_ROLE,
              is_alignLeft: false,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: 0.05.sh,
            ),

            signin_as_agent(),
            SizedBox(height: 0.03.sh),

           
            signin_as_client(),
            SizedBox(height: 0.09.sh),

          ]),
        ),
      ),
    );
  }

  Widget signin_as_agent() {
    return CustomButton(
        text: AppStrings.CONTINUE_AS_AGENT,
        is_shadow: false,
        fontWeight: FontWeight.w500,
        fontsize: 16.sp,
        is_spaceBetween: false,
        btnimg: AssetPaths.HOME_USER_ICON,
        
        onclick: () {
          AppConstant.is_agent=true;
         Get.toNamed(Paths.PRE_LOGIN_SCREEN_ROUTE);
        }
        );
  }

  Widget signin_as_client() {
    return CustomButton(
      fontsize: 16.sp,
      is_spaceBetween: false,
        fontWeight: FontWeight.w500,
      is_shadow: false,
      text: AppStrings.CONTINUE_AS_CLIENT,
      color: AppColors.BLACK_COLOR,
       btnimg: AssetPaths.USER_ICON,
      onclick: () {
        AppConstant.is_agent=false;
       Get.toNamed(Paths.PRE_LOGIN_SCREEN_ROUTE);
      },
    );
  }



}