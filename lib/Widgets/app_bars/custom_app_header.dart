import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppHeader extends StatelessWidget {
  bool is_registration;
  String? title;
  String? leading;
  Function()? onclickLead;
  String? action;
  Function()? onclickAction;
  bool? is_search;
  Color? color;
  Widget? headChild;

  CustomAppHeader({
    Key? key,
    this.is_registration = true,
    this.title,
    this.action,
    this.leading,
    this.onclickAction,
    this.onclickLead,
    this.is_search = false,
    this.color,
    this.headChild,
  }) : super(key: key);

  // static const _images = [
  //   // AssetPaths.BACKGROUND_FORGOT_IMAGE,
  //   // AssetPaths.BACKGROUND_RESET_IMAGE,
  //   // AssetPaths.BACKGROUND_OTP_IMAGE,
  //   AssetPaths.BACKGROUND_LOGIN_IMAGE,
  //   AssetPaths.EVENT_IMAGE
  // ];
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // headImagePath != null
        ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: is_search == true ? 0.11.sh : 0.1.sh,
            minWidth: 1.sw,
            maxWidth: 1.sw,
          ),
          child: DecoratedBox(
            decoration:
                is_registration == false
                    ? const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                      color: AppColors.HOME_BACKGROUND_COLOR,
                    )
                    : const BoxDecoration(color: AppColors.TRANSPARENT_COLOR),
          ),
        ),
        AppBar(
          leadingWidth: 65.sp,
          toolbarHeight: 0.09.sh,
          backgroundColor: AppColors.TRANSPARENT_COLOR,
          elevation: 0.0,
          title: Text(
            title ?? "",
            style: TextStyle(
              color: AppColors.BLACK_COLOR,
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          centerTitle: true,
          leading:
              leading != null
                  ? Builder(
                    builder: (context) {
                      return GestureDetector(
                        onTap: onclickLead,
                        child: Image.asset(
                          leading!,
                          alignment: Alignment.center,
                          scale: 3.5,
                        ),
                      );
                    },
                  )
                  : const SizedBox(),
          actions: [
            action != null
                ? Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: InkWell(
                    onTap: onclickAction,
                    child: Image.asset(
                      action!,
                      scale: 3.5.w,
                      alignment: Alignment.center,
                    ),
                  ),
                )
                : const SizedBox(),
          ],
        ),
        // headImagePath == null
        // headimagesList.isNotEmpty
        headChild ?? const SizedBox.shrink(),
      ],
    );
  }
}
