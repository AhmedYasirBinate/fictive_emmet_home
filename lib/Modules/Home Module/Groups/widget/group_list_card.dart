import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/user_avatar/custom_avatar.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GroupCard extends StatelessWidget {
  String? groupName, name;
  String? imagePath;
  final Function()? onMenuTap;
  final Function()? onShareNowTap;

  final bool isShare;
  final bool isRemove;
  final bool isCLient;
  bool? isLoading;
  GroupCard(
      {Key? key,
      this.groupName,
      this.name,
      this.imagePath,
      this.onMenuTap,
      this.onShareNowTap,
      this.isLoading = false,
      this.isCLient = false,
      this.isRemove = false,
      this.isShare = false})
      : super(key: key);
  // final GroupModel? groupModel;
  // final ClientModel? clientModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
              top: 10,
              bottom: 10,
              left: isShare || isRemove ? 10 : 0,
              right: isShare || isRemove ? 10 : 0)
          .r,
      decoration: BoxDecoration(
          color: AppColors.WHITE_COLOR,
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          isCLient
              ? UserAvatar(
                  radius: isRemove ? 14 : 20,
                  userImage: imagePath ?? AssetPaths.USER_IMAGE,
                )
              : Stack(
                  children: [
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                          // color: Colors.red,
                          image: imagePath != null
                              ? DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(
                                    imagePath!,
                                  ),
                                )
                              : const DecorationImage(
                                  fit: BoxFit.cover,
                                  image: AssetImage(
                                    AssetPaths.PROEPRTY_IMAGE,
                                  ),
                                ),
                          borderRadius: BorderRadius.circular(12)),
                      child: Container(
                          // height: 30,
                          // width: 90,
                          // decoration: BoxDecoration(
                          //   color: AppColors.RED_COLOR
                          // )
                          ),
                    ),
                    Positioned(
                      bottom: 0,
                      // left: 0,
                      child: Container(
                        height: 50,
                        width: 90,
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.RED_COLOR.withOpacity(.1),
                                  AppColors.RED_COLOR.withOpacity(.8)
                                ]),
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
              child: CustomText(
            text: !isCLient ? groupName : name,
          )),
          isShare
              ? GestureDetector(
                  onTap: onShareNowTap,
                  child: _buildButtonWidget(AppStrings.SHARE_NOW),
                )
              : isRemove
                  ? GestureDetector(
                      onTap: onShareNowTap,
                      child: _buildButtonWidget(AppStrings.REMOVE),
                    )
                  : IconButton(
                      onPressed: onMenuTap,
                      icon: const Icon(Icons.more_vert_rounded)),
        ],
      ),
    );
  }

  Container _buildButtonWidget(String title) {
    return Container(
      // constraints: BoxConstraints(minWidth: 110.w),
      // height: 30.h,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8).r,
      decoration: BoxDecoration(
        color: AppColors.RED_COLOR,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 2,
            offset: const Offset(0, 2), // Adjust the shadow offset as needed
          ),
        ],
        borderRadius: BorderRadius.circular(40),
      ),
      child: CustomText(
          color: AppColors.WHITE_COLOR, align: Alignment.center, text: title),
    );
  }
}
