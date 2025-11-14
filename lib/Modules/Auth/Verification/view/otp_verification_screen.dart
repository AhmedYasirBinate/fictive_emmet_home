import 'dart:async';
import 'package:emmet/Modules/Auth/Verification/widget/otp_verification_form.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OTPVerification extends StatefulWidget {
  const OTPVerification({Key? key}) : super(key: key);

  @override
  State<OTPVerification> createState() => _OTPVerificationState();
}

class _OTPVerificationState extends State<OTPVerification> {
final int _duration = 59;

bool isTimeComplete = false;



  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      
        leading: AssetPaths.BACK_ICON,
        onclickLead: () {
          Get.back();
          isTimeComplete=true;
          // _timer.cancel();
        },
        is_registration: true,
        child: SingleChildScrollView(
          child: Column(
            children: [
              OtpVerificationForm(duration: _duration, isTimeComplete: isTimeComplete,
              ),
              // SizedBox(height: 0.05.sh,),
        
            ],
          ),
        ));
  }

 

  

 
}
