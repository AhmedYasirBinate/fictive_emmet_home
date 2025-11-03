import 'dart:developer';
import 'dart:io';

import 'package:emmet/Modules/Auth/bloc/models/login_model.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/toast.dart';
import 'package:emmet/utils/validation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../services/network/firebase_messaging_service.dart';
import '../../../../utils/app_constant.dart';
import '../../bloc/provider/auth_provider.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  /// Form Key
  final GlobalKey<FormState> signInKey = GlobalKey<FormState>();

  /// Text Editing Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: signInKey,
      child: Column(
        children: [
          _emailTextField(),
          SizedBox(height: 15.h),
          _signInButton(context: context),
        ],
      ),
    );
  }

  Widget _emailTextField() {
    return CustomTextField(
      label: AppStrings.EMAIL_FIELD,
      prefxicon: AssetPaths.EMAIL_ICON,
      keyboardType: TextInputType.emailAddress,
      fillColor: AppColors.WHITE_COLOR.withOpacity(0.5),
      inputFormatters: [LengthLimitingTextInputFormatter(35)],
      controller: emailController,
      validator: (value) {
        return FieldValidator.validateEmail(value!);
      },
    );
  }

  Widget _signInButton({BuildContext? context}) {
    return Consumer<AuthProvider>(
      builder: (context, val, _) {
        if (val.loginState == States.success) {
          Future.delayed(
            const Duration(milliseconds: 50),
          ).then((value) => Get.offNamed(Paths.OTP_VERIFICATION_SCREEN_ROUTE));

          // Toast_Message(toastmsg: "OTP verification code has been sent.");
          val.initState();
        }
        return val.loginState == States.loading
            ? const CircularProgressIndicator(
              backgroundColor: AppColors.WHITE_COLOR,
              color: AppColors.RED_COLOR,
            )
            : CustomButton(
              text: AppStrings.CONTINUE_BUTTON,
              onclick: () async {
                try {
                  final isValid = signInKey.currentState!.validate();
                  if (!isValid) {
                    return;
                  }
                  signInKey.currentState!.save();
                  FocusScope.of(context).unfocus();
                  debugPrint("before getting token...");
                  await FirebaseMessaging.instance.requestPermission();
                  String? token = await FirebaseMessagingService().getToken();
                  debugPrint("After getting token... $token");
                  val.login(
                    LoginModel(
                      email: emailController.text,
                      userDeviceType:
                          Platform.isAndroid
                              ? AppStrings.ANDROID
                              : AppStrings.IOS,
                      userDeviceToken: token,
                      role: AppConstant.is_agent ? "agent" : "user",
                    ),
                  );
                } catch (e) {
                  CustomToast().showToast(message: "Something went wrong");
                  log("Error while logging in: $e");
                }
              },
            );
      },
    );
  }
}
