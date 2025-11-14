import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_app_existing_dialog.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotificationStatus = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: screeen_padding.screenPadding),
      child: SingleChildScrollView(
        child: Column(
          children: [
            20.verticalSpace,
            tileButtonWidget(
                is_shadow: true,
                text: AppStrings.NOTIFICATIONS,
                color: AppColors.WHITE_COLOR,
                textcolor: AppColors.BLACK_COLOR,
                child: Transform.scale(
                  scale: .8,
                  child: CupertinoSwitch(
                    activeTrackColor: AppColors.RED_COLOR,
                    thumbColor: AppColors.WHITE_COLOR,
                    value: pushNotificationStatus,
                    onChanged: (v) {
                      if (v) {}
                      setState(() {
                        pushNotificationStatus = v;
                        Toast_Message(
                            toastmsg: v
                                ? "Notification is turned ON"
                                : "Notification is turned OFF");
                      });
                    },
                  ),
                )),
            // 10.verticalSpace,
            // tileButtonWidget(
            //   text: AppStrings.CARD_DETAILS,
            //   color: AppColors.BLACK_COLOR,
            //   textcolor: AppColors.WHITE_COLOR,
            //   child: Icon(
            //     Icons.play_arrow,
            //     size: 17.sp,
            //     color: AppColors.WHITE_COLOR,
            //   ),
            // ),

            // 10.verticalSpace,
            // tileButtonWidget(
            //   onclick: () {
            //     Get.toNamed(Paths.CONTENT_SCREEN_ROUTE,
            //         arguments: AppStrings.TERMS_AND_CONDITIONS);
            //   },
            //   text: AppStrings.TERMS_AND_CONDITIONS,
            //   color: AppColors.BLACK_COLOR,
            //   textcolor: AppColors.WHITE_COLOR,
            //   child: Icon(
            //     size: 17.sp,
            //     Icons.play_arrow,
            //     color: AppColors.WHITE_COLOR,
            //   ),
            // ),
            AppConstant.is_agent
                ? Column(
                    children: [
                      10.verticalSpace,
                      tileButtonWidget(
                        onclick: () {
                          Get.toNamed(Paths.SUBSCRIPTION_SCREEN_ROUTE,
                              arguments: false);
                        },
                        text: AppStrings.SUBSCRPTION,
                        color: AppColors.BLACK_COLOR,
                        textcolor: AppColors.WHITE_COLOR,
                        child: Icon(
                          Icons.play_arrow,
                          size: 17.sp,
                          color: AppColors.WHITE_COLOR,
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),

            10.verticalSpace,
            Center(
              child: CustomButton(
                onclick: () {
                  showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (context) {
                        return Consumer<AuthProvider>(
                            builder: (context, val, _) {
                          if (val.deleteAccountState == States.success) {
                            Future.delayed(const Duration(milliseconds: 50))
                                .then((value) {
                              AppConstant.is_agent = false;

                              Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
                              Toast_Message(
                                  toastmsg: "Account Deleted Successfully ");
                            });
                          }
                          return CustomAppExitDialog(
                              text2: AppStrings.DELETE,
                              showProgressBar:
                                  val.deleteAccountState == States.loading
                                      ? true
                                      : false,
                              message: AppStrings.ARE_YOUR_SURE_DELETE,
                              ontap: () {
                                val.deleteAccount();

                                // AppConstant.is_agent = false;

                                // Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
                                // Toast_Message(
                                //     toastmsg: "Account Deleted Successfully ");
                              });
                        });
                      });
                },
                // width: .8.sw,
                text: AppStrings.DELETE_ACCOUNT,
                textcolor: AppColors.WHITE_COLOR,
              ),
            ),
            // 10.verticalSpace,
            // CustomButton(
            //   onclick: () {
            //     showDialog(
            //         barrierDismissible: false,
            //         context: context,
            //         builder: (context) {
            //           return CustomAppExitDialog(
            //               text2: AppStrings.LOGOUT,
            //               message: AppStrings.DO_YOU_WANT_TO_LOGOUT,
            //               ontap: () {
            //                                     AppConstant.is_agent = false;

            //                 Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
            //                 Toast_Message(toastmsg: "Logout Successfully");
            //               });
            //         });
            //   },
            //   // width: .8.sw,
            //   text: AppStrings.LOGOUT,
            //   textcolor: AppColors.WHITE_COLOR,
            // ),
          ],
        ),
      ),
    );
  }

  Row _buildTextRow({
    required String firstText,
    required String secondText,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: CustomText(
            align: Alignment.centerLeft,
            text: firstText,
          ),
        ),
        Expanded(
          child: CustomText(
            // textAlign: TextAlign.end,
            is_alignLeft: false,
            align: Alignment.topRight,
            text: secondText,
          ),
        )
      ],
    );
  }

  Widget tileButtonWidget(
      {required String text,
      Color? color,
      final Color? textcolor,
      final Widget? child,
      final double? iconsize,
      final Function()? onclick,
      bool? is_shadow}) {
    return GestureDetector(
      onTap: onclick,
      child: Container(
        // width: width ?? 1.sw,
        // height: height ?? 0.065.sh,
        padding:
            is_shadow == true ? EdgeInsets.all(10.sp) : EdgeInsets.all(18.sp),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50.sp),
            color: color ?? AppColors.RED_COLOR,
            boxShadow: is_shadow == false
                ? null
                : [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 10,
                        blurRadius: 10)
                  ]),
        child: Padding(
          padding: const EdgeInsets.only(left: 12, right: 12),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            CustomText(
              text: text,
              color: textcolor ?? AppColors.WHITE_COLOR,
              fontsize: 14.sp,
            ),
            if (child != null) child
            // ? Padding(
            //     padding: EdgeInsets.only(
            //         right: is_spaceBetween == true ? 0.sp : 10.sp),
            //     child: Image.asset(btnimg!, scale: iconsize ?? 4),
            //   )
            // : const SizedBox(width: 0.0),
          ]),
        ),
      ),
    );
  }
}
