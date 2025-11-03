import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/assets_paths.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar(
      {super.key,
      required this.radius,
      required this.userImage,
      this.hasActiveIcon = false});
  final double radius;
  final String? userImage;
  final bool hasActiveIcon;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.RED_COLOR)),
          child: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.RED_COLOR)),
            child: userImage != null
                ? CircleAvatar(
                    radius: radius.sp,
                    backgroundImage:
                        NetworkImage(dotenv.get("IMAGE_URL") + userImage!),
                  )
                : CircleAvatar(
                    radius: radius.sp,
                    backgroundImage: const AssetImage(AssetPaths.USER_IMAGE),
                  ),
          ),
        ),
        hasActiveIcon
            ? Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4).r,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.BLACK_COLOR,
                      border: Border.all(color: AppColors.BLACK_COLOR)),
                ))
            : const SizedBox()
      ],
    );
  }
}
