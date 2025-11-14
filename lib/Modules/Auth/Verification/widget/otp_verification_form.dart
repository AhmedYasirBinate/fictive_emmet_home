import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:emmet/Modules/Auth/bloc/models/otp_verifiaction_model.dart';
import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/app_logo.dart';
import 'package:emmet/Widgets/text_widgets/rich_text_widget.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

import '../../../../services/network/firbase_phone_login.dart';

class OtpVerificationForm extends StatefulWidget {
  bool isTimeComplete;
  int duration;

  OtpVerificationForm(
      {required this.duration, this.isTimeComplete = false, super.key});

  @override
  State<OtpVerificationForm> createState() => _OtpVerificationFormState();
}

class _OtpVerificationFormState extends State<OtpVerificationForm> {
  final TextEditingController pinController = TextEditingController();

  final CountDownController _countDownController = CountDownController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: screeen_padding.screenPadding),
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
              text: AppStrings.VERIFICATION,
              is_alignLeft: false,
              fontWeight: FontWeight.w500,
              fontsize: 17,
            ),
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.1.sw),
              child: CustomText(
                align: Alignment.center,
                text: AppStrings.WE_SEND_A_SIX_DIGIT,
                is_alignLeft: false,
                fontsize: 12,
              ),
            ),
            // SizedBox(height: 0.05.sh),
            //----------------Pin Code Field----------------
            SizedBox(height: 0.02.sh),
            pinCodeWidget(context),
            SizedBox(height: 0.05.sh),

            //----------------Timmer----------------
            // widget.Timer ?? SizedBox.shrink(),
            _circularCountDownTimerWidget(),
            SizedBox(height: 0.19.sh),
            //----------------Didn't Receive Code----------------
          ]),
        ),
        didntReceiveCodeWidget(),
      ],
    );
  }

  Widget pinCodeWidget(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, val, _) {
      if (val.otpState == States.success || val.socialState == States.success) {
        if (val.userdata!.data!.userIsProfileComplete == 1) {
          Future.delayed(const Duration(milliseconds: 50)).then((value) =>
              Get.offNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE));
        } else {
          Future.delayed(const Duration(milliseconds: 50)).then((value) =>
              Get.offNamed(Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
                  arguments: AppStrings.CREATEG_PROFILE));
        }

        val.initState();
      }
      if(val.otpState==States.failure ||val.socialState == States.failure){
        pinController.clear();
      }
      if (val.socialState == States.failure) {
        val.initState();
        Future.delayed(const Duration(milliseconds: 50))
            .then((value) => Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE));
      }

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: PinCodeTextField(
          cursorColor: AppColors.BLACK_COLOR,
          autovalidateMode: AutovalidateMode.disabled,
          appContext: context,
          length: 6,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.BLACK_COLOR),
          pinTheme: PinTheme(
              fieldHeight: .06.sh,
              fieldWidth: .12.sw,
              activeFillColor: AppColors.TRANSPARENT_COLOR,
              inactiveFillColor: AppColors.TRANSPARENT_COLOR,
              selectedFillColor: AppColors.TRANSPARENT_COLOR,
              activeColor: AppColors.BLACK_COLOR,
              inactiveColor: AppColors.BLACK_COLOR,
              selectedColor: AppColors.BLACK_COLOR,
              borderRadius: BorderRadius.circular(10),
              shape: PinCodeFieldShape.box),
          showCursor: true,
          animationDuration: const Duration(milliseconds: 300),
          enableActiveFill: true,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            debugPrint(value);
          },
          controller: pinController,
          onCompleted: (value) {
            if (pinController.text == "") {
              Toast_Message(toastmsg: "OTP field can't be empty.");
              // }else if (!pinController.text.isNumericOnly) {
              //   Toast_Message(toastmsg: "Invalid OTP");
            } else {
              if (Get.arguments != null) {
                LoginWithPhoneService.instance.verifyPhoneCode(
                    countrycode: Get.arguments[0],
                    phoneNumber: Get.arguments[1],
                    context: context,
                    verificationId: Get.arguments[2],
                    verificationCode: pinController.text);
              } else {
                val.otpVerify(OtpVerificationModel(
                    userId: val.userId.toString(),
                    verifiedCode: pinController.text));

              }
            }
          },
        ),
      );
    });
  }

  Widget _circularCountDownTimerWidget() {
    return Consumer<AuthProvider>(builder: (context, val, _) {
      return val.otpState == States.loading || val.socialState == States.loading
          ? const CircularProgressIndicator(
              backgroundColor: AppColors.WHITE_COLOR,
              color: AppColors.RED_COLOR,
            )
          : Align(
              alignment: Alignment.center,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.WHITE_COLOR.withOpacity(0.6),
                  shape: BoxShape.circle,
                ),
                child: CircularCountDownTimer(
                  duration: widget.duration,
                  initialDuration: 0,
                  controller: _countDownController,
                  width: 0.29.sw,
                  height: 0.2.sh,
                  strokeWidth: 5,
                  ringColor: AppColors.TRANSPARENT_COLOR,
                  fillColor: AppColors.RED_COLOR,
                  // backgroundColor: AppColors.WHITE_COLOR.withOpacity(0.5),
                  strokeCap: StrokeCap.round,
                  textStyle: const TextStyle(
                    fontSize: 18.0,
                    color: AppColors.BLACK_COLOR,
                  ),
                  textFormat: CountdownTextFormat.MM_SS,
                  isReverse: true,
                  isReverseAnimation: true,
                  isTimerTextShown: true,
                  autoStart: true,
                  onStart: () {
                    debugPrint('Countdown Started');
                  },

                  onComplete: () {
                    setState(() {
                      widget.isTimeComplete = true;
                    });

                    debugPrint('Countdown Ended');
                  },
                ),
              ),
            );
    });
  }

  Widget didntReceiveCodeWidget() {
    return Consumer<AuthProvider>(builder: (context, val, _) {
      if (val.verifyResendOtpState == States.success) {
        Toast_Message(toastmsg: "OTP verification code has been resend.");

        Future.delayed(const Duration(milliseconds: 50)).then((value) {
          setState(() {
            _countDownController.start();

            widget.isTimeComplete = false;
          });
        });
        val.initState();
      }
      return val.verifyResendOtpState == States.loading
          ? const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  backgroundColor: AppColors.WHITE_COLOR,
                  color: AppColors.RED_COLOR,
                )
              ],
            )
          : Container(
              padding: const EdgeInsets.only(bottom: 50, top: 15),
              alignment: Alignment.center,
              width: 1.sw,
              // color: AppColors.BLACK_COLOR.withOpacity(0.3),
              child: RichTextWidget(
                  text: AppStrings.DONT_RECEIVE_THE_CODE,
                  subText: AppStrings.RESEND,
                  subTextColor: widget.isTimeComplete
                      ? AppColors.RED_COLOR
                      : AppColors.GREY_COLOR,
                  onSubTextPress: () {
                    FocusScope.of(context).unfocus();
                    if (widget.isTimeComplete) {
                      pinController.clear();

                      val.verifyResendOtp(
                          OtpVerificationModel(userId: val.userId));
                    }
                  }),
            );
    });
  }
}
