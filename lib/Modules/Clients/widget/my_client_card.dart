import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/user_avatar/custom_avatar.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Widgets/text_widgets/rich_text_widget.dart';
import '../../../../utils/app_color.dart';

class MyClientCard extends StatelessWidget {
  String? imagepath, name;
  MyClientCard({Key? key, this.onTap, this.imagepath, this.name})
      : super(key: key);

  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10).r,
      decoration: BoxDecoration(
          color: AppColors.WHITE_COLOR,
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          UserAvatar(
            radius: 20,
            userImage: imagepath,
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
              child: CustomText(
            text: name ?? AppStrings.SARA_SMITH,
          )),
          RichTextWidget(
            fontSize: 14.sp,
            onSubTextPress: onTap,
            subText: AppStrings.VIEW_PROFILE,
            subTextColor: AppColors.RED_COLOR,
            isSubTextUnderline: true,
          ),
        ],
      ),
    );
  }
}
