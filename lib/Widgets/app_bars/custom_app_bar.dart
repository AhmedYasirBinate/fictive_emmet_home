import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

PreferredSizeWidget? CustumAppBar(
  BuildContext context,
  final String? title,
  final String? isLeading,
  void Function()? onclickLead,
  final String? isAction,
  void Function()? onclickAction,
  bool? is_registration,
) {
  return AppBar(
    leadingWidth: 65.sp,
    toolbarHeight: 0.09.sh,
    backgroundColor:
        is_registration == true
            ? AppColors.TRANSPARENT_COLOR
            : AppColors.HOME_BACKGROUND_COLOR,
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
        isLeading != null
            ? Builder(
              builder: (context) {
                return GestureDetector(
                  onTap: onclickLead,
                  child: Image.asset(
                    isLeading,
                    alignment: Alignment.center,
                    scale: 3.5,
                  ),
                );
              },
            )
            : const SizedBox(),
    actions: [
      isAction != null
          ? Padding(
            padding: EdgeInsets.only(top: 0.023.sh, right: 15, bottom: 15),
            child: InkWell(
              onTap: onclickAction,
              child: Image.asset(
                isAction,
                color:
                    isAction == AssetPaths.EDIT_ICON
                        ? AppColors.BLACK_COLOR
                        : null,
                scale: 4,
                alignment: Alignment.center,
              ),
            ),
          )
          : const SizedBox(),
    ],
  );
}
