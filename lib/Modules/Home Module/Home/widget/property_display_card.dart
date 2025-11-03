import 'package:emmet/Modules/Home%20Module/Groups/models/groups_post_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/view/save_to_watch_later_screen.dart';
import 'package:emmet/Modules/Home%20Module/Home/view/property_details_screen.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';

import 'package:emmet/Widgets/text_widgets/rich_text_widget.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/user_avatar/custom_avatar.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../model/property_list_model.dart';
import 'video_avtar.dart';

class PropertyDisplayCard extends StatelessWidget {
  void Function()? ontapMore;
  Widget? child;
  final bool showUserInfo;
  final bool hasMenuButton;
  dynamic propertyListModelData;
  GroupPostsModelData? groupPostsModelData;

  int index;

  PropertyDisplayCard(
      {Key? key,
      this.child,
      this.ontapMore,
      this.propertyListModelData,
      this.groupPostsModelData,
      required this.index,
      this.showUserInfo = false,
      this.hasMenuButton = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 300,
      padding:
          const EdgeInsets.only(top: 16, bottom: 16, left: 16, right: 16).r,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(.2),
                offset: const Offset(2, 2),
                spreadRadius: 2,
                blurRadius: 20)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          showUserInfo && !hasMenuButton
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Get.toNamed(Paths.VIEW_CLIENT_PROFILE_SCREEN_ROUTE,
                        //     arguments: index);
                      },
                      child: UserAvatar(
                          radius: 15,
                          userImage: groupPostsModelData?.agentId?.userImage ??
                              propertyListModelData?.agentId?.userImage ??
                              ""),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: CustomText(
                        text: groupPostsModelData?.name ??
                            "${propertyListModelData?.agentId?.firstName} ${propertyListModelData?.agentId?.lastName}" ??
                            "",
                      ),
                    ),
                    Consumer<CoreProvider>(builder: (context, val, _) {
                      return InkWell(
                          onTap: ontapMore,
                          child: Container(
                            height: 20,
                            width: 20,
                            child: Image.asset(
                              AssetPaths.DOTS_ICON,
                              scale: 3,
                            ),
                          ));
                    })
                  ],
                )
              : const SizedBox(),

          showUserInfo ? 10.verticalSpace : 0.verticalSpace,

          //Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: groupPostsModelData?.name ??
                    propertyListModelData?.name ??
                    "",
                fontsize: 14.sp,
              ),
              hasMenuButton
                  ? GestureDetector(
                      onTap: ontapMore,
                      child: Image.asset(
                        AssetPaths.DOTS_ICON,
                        scale: 5,
                      ),
                    )
                  : const SizedBox()
            ],
          ),
          const SizedBox(
            height: 10,
          ),

          ///Property Description
          RichTextWidget(
            // text: "${propertyListModelData!.name!.substring(0, 70)} ",
            text:
                "${groupPostsModelData?.description ?? propertyListModelData?.description ?? ""} ",
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
            onSubTextPress: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AppConstant.is_agent
                          ? PropertyDetails(
                              propertyListModelData: propertyListModelData,
                            )
                          : child ??
                              SaveToWatchLaterScreen(
                                propertyListModelData: propertyListModelData,
                              )));
            },
            // subText: AppStrings.SEE_MORE,
            subTextColor: AppColors.RED_COLOR,
            isSubTextUnderline: true,
          ),

          const SizedBox(
            height: 10,
          ),

          GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AppConstant.is_agent
                            ? PropertyDetails(
                                propertyListModelData: propertyListModelData,
                              )
                            : child ??
                                SaveToWatchLaterScreen(
                                  propertyListModelData: propertyListModelData,
                                )));
              },
              child: VideoAvatar(
                shareUrl: propertyListModelData?.videoUrl ?? "",
                height: 170,
                category: groupPostsModelData?.categoryId?.name ??
                    propertyListModelData?.categoryId?.name ??
                    "",
                imageURL: groupPostsModelData?.thunmbnail?[0] ??
                    propertyListModelData?.thunmbnail?[0],
                propertyId:
                    groupPostsModelData?.Id ?? propertyListModelData?.Id ?? "",
                videoURL: groupPostsModelData?.videos?[0] ??
                    propertyListModelData?.videos?[0],
              ))
        ],
      ),
    );
  }
}

class PropertyDisplayCardClient extends StatelessWidget {
  void Function()? ontapMore;
  Widget? child;
  final bool showUserInfo;
  final bool hasMenuButton;
  PropertyListModelData? propertyListModelData;
  GroupPostsModelData? groupPostsModelData;

  PropertyDisplayCardClient(
      {Key? key,
      this.child,
      this.ontapMore,
      this.groupPostsModelData,
      this.propertyListModelData,
      this.showUserInfo = false,
      this.hasMenuButton = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 300,
      padding:
          const EdgeInsets.only(top: 16, bottom: 16, left: 16, right: 16).r,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(.2),
                offset: const Offset(2, 2),
                spreadRadius: 2,
                blurRadius: 20)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          showUserInfo && !hasMenuButton
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Paths.VIEW_CLIENT_PROFILE_SCREEN_ROUTE);
                      },
                      child: const UserAvatar(
                          radius: 15, userImage: AssetPaths.USER_IMAGE),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: CustomText(
                        text: AppStrings.ROBERT_FOX,
                      ),
                    ),
                    GestureDetector(
                      onTap: ontapMore,
                      child: Image.asset(
                        AssetPaths.DOTS_ICON,
                        scale: 5,
                      ),
                    )
                  ],
                )
              : const SizedBox(),

          showUserInfo ? 10.verticalSpace : 0.verticalSpace,

          //Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: propertyListModelData?.name ?? "",
                fontsize: 14.sp,
              ),
              // hasMenuButton
              //     ? GestureDetector(
              //         onTap: ontapMore,
              //         child: Image.asset(
              //           AssetPaths.DOTS_ICON,
              //           scale: 5,
              //         ),
              //       )
              //     : const SizedBox()
            ],
          ),
          const SizedBox(
            height: 10,
          ),

          ///Property Description
          RichTextWidget(
            text: "${AppStrings.LOREM_IPSUM_TEXT.substring(0, 70)} ",
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
            onSubTextPress: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AppConstant.is_agent
                          ? PropertyDetails(
                              propertyListModelData: propertyListModelData,
                            )
                          : child ??
                              SaveToWatchLaterScreen(
                                propertyListModelData: propertyListModelData,
                              )));
            },
            subText: AppStrings.SEE_MORE,
            subTextColor: AppColors.RED_COLOR,
            isSubTextUnderline: true,
          ),

          const SizedBox(
            height: 10,
          ),

          GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AppConstant.is_agent
                            ? PropertyDetails(
                                propertyListModelData: propertyListModelData,
                              )
                            : child ??
                                SaveToWatchLaterScreen(
                                  propertyListModelData: propertyListModelData,
                                )));
              },
              child: const VideoAvatarClient(
                height: 170,
              ))
        ],
      ),
    );
  }
}
