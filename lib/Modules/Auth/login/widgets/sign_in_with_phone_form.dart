import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Modules/Auth/login/widgets/phone_no_textfield.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../utils/enums.dart';

class SignInWithPhoneFormWidget extends StatelessWidget {
  SignInWithPhoneFormWidget({super.key});

  /// Form Key
  final GlobalKey<FormState> signInKey = GlobalKey<FormState>();

  /// Text Editing Controllers
  final TextEditingController phone_controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: signInKey,
      child: Column(
        children: [
          phoneTextField(),
          SizedBox(height: 15.h),
          // SizedBox(height: 5.0.h),
          continueButton(context: context),
        ],
      ),
    );
  }

  String? countryCode;
  Widget phoneTextField() {
    return PhoneNumberTextField(
      controller: phone_controller,
      label: AppStrings.PHONE_NUMBER,
      onChanged: (value) {
        print(value);
        countryCode = value.countryCode;
        print(phone_controller.text);
        print(value.countryCode);
      },
      backgroundColor: AppColors.WHITE_COLOR.withOpacity(0.5),
    );
  }

  Widget continueButton({BuildContext? context}) {
    return Consumer<AuthProvider>(builder: (context, val, _) {
      if (val.phoneState == States.success) {
        // Get.offNamed(Paths.OTP_VERIFICATION_SCREEN_ROUTE);
        // Toast_Message(toastmsg: "OTP verification code has been sent.");
        // FocusScope.of(context!).unfocus();
        AppConstant.is_phone = true;
      }

      return val.phoneState == States.loading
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
              text: AppStrings.CONTINUE_BUTTON,
              onclick: () {
                final isValid = signInKey.currentState!.validate();
                if (!isValid) {
                  return;
                }
                signInKey.currentState!.save();
                val.loginwithphone(
                    context: context,
                    phoneNumber: phone_controller.text,
                    countrycode: countryCode);
                // Get.offNamed(Paths.OTP_VERIFICATION_SCREEN_ROUTE);
                // Toast_Message(toastmsg: "OTP verification code has been sent.");
                // FocusScope.of(context!).unfocus();
                // AppConstant.is_phone = true;
              },
            );
    });
  }
}
