import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/dropdown/custom_dropdown.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_bottom_sheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../Modules/Auth/bloc/provider/auth_provider.dart';

class CustomTwoOpetionBottomSheet extends StatelessWidget {
  Function()? ontap1, ontap2;
  String? text1, text2, path1, path2, videoURL, shareUrl;
  bool? is_share;

  CustomTwoOpetionBottomSheet(
      {Key? key,
      this.text1,
      this.text2,
      this.path1,
      this.shareUrl,
      this.path2,
      this.videoURL,
      this.ontap1,
      this.ontap2,
      this.is_share = false})
      : super(key: key);

  // bool _keyboardVisible = false;

  @override
  Widget build(BuildContext context) {
    // _keyboardVisible = MediaQuery.of(context).viewInsets.bottom != 0;
    return CustomBottomSheet(
        height: is_share == true
            ? 0.25.sh
            : text2 != null
                ? 0.15.sh
                : 0.1.sh,
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: screeen_padding.screenPadding),
          child: Column(
            children: [
              rowWidget(title: text1, assetpath: path1, ontap: ontap1),
              // ignore: prefer_const_constructors
              text2 != null ? Divider() : SizedBox.shrink(),
              text2 != null
                  ? rowWidget(title: text2, assetpath: path2, ontap: ontap2)
                  : const SizedBox.shrink(),
              const SizedBox(height: 10,),
              context.read<AuthProvider>().userdata!.data!.role=="agent"  ? shareWidget() : const SizedBox.shrink()
            ],
          ),
        ));
  }

  Row shareWidget() {
    return Row(
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.only(top: 10.sp),
            padding: EdgeInsets.all(15.sp),
            decoration: BoxDecoration(
                color: AppColors.BLACK_COLOR,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.sp),
                    bottomLeft: Radius.circular(30.sp))),
            child: Padding(
              padding: EdgeInsets.only(right: 10.0.w, left: 10.w),
              child: CustomText(
                text: shareUrl ?? "",
                maxLines: 1,
                color: AppColors.WHITE_COLOR,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.back();
            Clipboard.setData(ClipboardData(text: shareUrl.toString()));
            Toast_Message(toastmsg: "link copied Successfully");
          },
          child: Container(
            margin: EdgeInsets.only(top: 10.sp),
            padding: EdgeInsets.all(15.sp),
            decoration: BoxDecoration(
                color: AppColors.RED_COLOR,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(30.sp),
                    bottomRight: Radius.circular(30.sp))),
            child: Padding(
              padding: EdgeInsets.only(left: 00.w),
              child: Image.asset(
                AssetPaths.ATTACH_ICON,
                color: AppColors.WHITE_COLOR,
                scale: 5.3,
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget rowWidget({void Function()? ontap, String? assetpath, String? title}) {
    return GestureDetector(
      onTap: ontap,
      child: Row(
        children: [
          Image.asset(
            assetpath!,
            scale: 4,
            color: AppColors.RED_COLOR,
          ),
          SizedBox(width: 10.w),
          CustomText(text: title, fontsize: 12.sp)
        ],
      ),
    );
  }
}
