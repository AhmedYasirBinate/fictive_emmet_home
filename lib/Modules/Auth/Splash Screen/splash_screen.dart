import 'dart:async';
import 'dart:io';
import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/app_logo.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:entry/entry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../services/network/firebase_messaging_service.dart';
import '../../../services/network/shared_preference.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  AuthProvider? _authProvider;
  @override
  void initState() {
    Timer(const Duration(seconds: 4), () => _onComplete());
    super.initState();
  }

  void _onComplete() {
    // Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
    _checkCurrentUserMethod();
    //  Platform.isIOS
    //       ? Get.offAllNamed(Paths.PRE_LOGIN_SCREEN_ROUTE):
    //    Get.off(
    //   PreLogin(), //next page class
    //   duration: Duration(milliseconds: 1000), //duration of transitions, default 1 sec
    //   transition: Transition.rightToLeft //transition effect
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: 1.sw,
        height: 1.sh,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetPaths.SPLASH_BACKGROUND_IMAGE),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(bottom: 0.55.sh),
          child: Entry.scale(
            duration: const Duration(seconds: 3),
            child: AppLogo(scale: 3.5),
          ),
        ),
      ),
    );
  }

  Future<void> _checkCurrentUserMethod() async {
    try {
      await SharedPreference().sharedPreference;
      await FirebaseMessagingService().initializeNotificationSettings();
      FirebaseMessagingService().foregroundNotification();
      FirebaseMessagingService().backgroundTapNotification();

      if (SharedPreference().getUser() != null) {
        _authProvider = Provider.of<AuthProvider>(context, listen: false);
        try {
          context.read<AuthProvider>().setUser(
            SharedPreference().getParcedUser()!.toJson(),
          );
          if (_authProvider!.userdata!.data!.role == "agent") {
            AppConstant.is_agent = true;
            print("huzaifa");
          } else {
            AppConstant.is_agent = false;
          }

          if (_authProvider!.userdata!.data!.userIsProfileComplete == 1) {
            print(_authProvider!.userdata!.data!.userAuthentication);

            // if (AppConstant.is_agent == true) {
            //   if (_authProvider!.userdata!.data!.isSubscribed == 1) {
            //     Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
            //   } else {
            //     Get.offAllNamed(Paths.SUBSCRIPTION_SCREEN_ROUTE);
            //   }
            // } else {
            //   Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
            // }

            AppConstant.is_agent
                // ? Get.offAllNamed(Paths.SUBSCRIPTION_SCREEN_ROUTE)
                ? Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE)
                : Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
          } else {
            Get.offNamed(
              Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
              arguments: AppStrings.CREATEG_PROFILE,
            );
            // if (_authProvider!.userdata!.data!.role == 'user') {
            //   AppNavigation.navigateToRemovingAll(
            //       context, AppRouteName.COMPLETE_PROFILE_SCREEN);
            // } else {
            //   AppNavigation.navigateTo(
            //       context, AppRouteName.DRAWER_SCREEN_ROUTE);
            // }
          }
        } catch (e) {
          // AppNavigation.navigateToRemovingAll(
          //     context, AppRouteName.ROLE_SELECTION_SCREEN);
        }
      } else {
        Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
      }
    } catch (error) {
      print(error);
    }
  }
}
