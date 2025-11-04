import 'package:emmet/Modules/Home%20Module/Groups/models/groups_post_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/property_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/video_player.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/user_avatar/custom_avatar.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../Auth/bloc/provider/auth_provider.dart';

class SaveToWatchLaterScreen extends StatefulWidget {
  PropertyListModelData? propertyListModelData;
  bool? is_buttonShow;
  SaveToWatchLaterScreen({
    Key? key,
    this.is_buttonShow = true,
    this.propertyListModelData,
  }) : super(key: key);

  @override
  State<SaveToWatchLaterScreen> createState() => _SaveToWatchLaterScreenState();
}

class _SaveToWatchLaterScreenState extends State<SaveToWatchLaterScreen> {
  final List<String> menuItems = [
    AppStrings.GROUP_MEMBER,
    AppStrings.EDIT_GROUP,
    AppStrings.DELETE_GROUP,
  ];

  AuthProvider? authProvider;

  @override
  void initState() {
    // TODO: implement initState
    authProvider = context.read<AuthProvider>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.HOME_BACKGROUND_COLOR,
      body: SafeArea(
        child: Consumer<CoreProvider>(
          builder: (context, val, _) {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screeen_padding.screenPadding,
                    vertical: 10.h,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Image.asset(
                            AssetPaths.BACK_ICON,
                            alignment: Alignment.center,
                            scale: 3.5,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      UserAvatar(
                        radius: 15,
                        userImage:
                            widget.propertyListModelData?.agentId?.userImage,
                      ),
                      SizedBox(width: 10.w),
                      CustomText(
                        text:
                            "${widget.propertyListModelData?.agentId?.firstName ?? ""} ${widget.propertyListModelData?.agentId?.lastName ?? ""}",
                        fontWeight: FontWeight.w500,
                        color: AppColors.BLACK_COLOR,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: screeen_padding.screenPadding,
                  ),
                  child: Column(
                    children: [
                      viedeo_player(),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            CustomText(
                              text: widget.propertyListModelData?.name ?? "",
                              fontWeight: FontWeight.w500,
                            ),
                            const Spacer(),
                            CustomText(
                              text:
                                  widget
                                      .propertyListModelData
                                      ?.categoryId
                                      ?.name ??
                                  "",
                              fontWeight: FontWeight.w500,
                              color: AppColors.RED_COLOR,
                            ),
                          ],
                        ),
                      ),
                      CustomText(
                        text: widget.propertyListModelData?.description ?? "",
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(screeen_padding.screenPadding),
                  child: Builder(
                    builder: (context) {
                      return Consumer<CoreProvider>(
                        builder: (context, val, _) {
                          if (val.saveUnsaveVideoState == States.success) {
                            Future.delayed(
                              const Duration(milliseconds: 50),
                            ).then((value) {
                              // Get.back();
                              if (widget.propertyListModelData!.isSaved == 0) {
                                widget.propertyListModelData!.isSaved = 1;
                              } else {
                                widget.propertyListModelData!.isSaved = 0;
                                // val.savedVideosListModelData?.data
                                //     ?.remove(widget.propertyListModelData!);
                              }

                              Get.back();
                              val.initState();
                            });
                          }
                          return val.saveUnsaveVideoState == States.loading
                              ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    backgroundColor: AppColors.WHITE_COLOR,
                                    color: AppColors.RED_COLOR,
                                  ),
                                ],
                              )
                              : CustomButton(
                                onclick: () {
                                  val.saveUnsaveVideo({
                                    "property_id":
                                        widget.propertyListModelData!.Id,
                                    "agent_id":
                                        authProvider!.userdata!.data!.Id,
                                  });
                                },
                                text:
                                    widget.propertyListModelData!.isSaved == 1
                                        ? "Unsave"
                                        : "Save to watch later",
                              );
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),

      // bottomNavigationBar: ,
    );
  }

  Widget viedeo_player() {
    return Container(
      height: 0.25.sh,
      width: 1.sw,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: VideoPlayer(
          videoPath:
              dotenv.get("IMAGE_URL") +
              widget.propertyListModelData!.videos![0]!,
        ),
      ),
    );
  }
}

class SaveToWatchLaterGroupPostScreen extends StatefulWidget {
  GroupPostsModelData? propertyListModelData;
  bool? is_buttonShow;
  SaveToWatchLaterGroupPostScreen({
    Key? key,
    this.is_buttonShow = true,
    this.propertyListModelData,
  }) : super(key: key);

  @override
  State<SaveToWatchLaterGroupPostScreen> createState() =>
      _SaveToWatchLaterGroupPostScreenState();
}

class _SaveToWatchLaterGroupPostScreenState
    extends State<SaveToWatchLaterGroupPostScreen> {
  final List<String> menuItems = [
    AppStrings.GROUP_MEMBER,
    AppStrings.EDIT_GROUP,
    AppStrings.DELETE_GROUP,
  ];

  AuthProvider? authProvider;

  @override
  void initState() {
    // TODO: implement initState
    authProvider = context.read<AuthProvider>();
    print("huzaifa save to watch later detail");

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.HOME_BACKGROUND_COLOR,
      body: SafeArea(
        child: Consumer<CoreProvider>(
          builder: (context, val, _) {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screeen_padding.screenPadding,
                    vertical: 10.h,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Image.asset(
                            AssetPaths.BACK_ICON,
                            alignment: Alignment.center,
                            scale: 3.5,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      UserAvatar(
                        radius: 15,
                        userImage:
                            widget.propertyListModelData?.agentId?.userImage,
                      ),
                      SizedBox(width: 10.w),
                      CustomText(
                        text:
                            "${widget.propertyListModelData?.agentId?.firstName ?? ""} ${widget.propertyListModelData?.agentId?.lastName ?? ""}",
                        fontWeight: FontWeight.w500,
                        color: AppColors.BLACK_COLOR,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: screeen_padding.screenPadding,
                  ),
                  child: Column(
                    children: [
                      viedeo_player(),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            CustomText(
                              text: widget.propertyListModelData?.name ?? "",
                              fontWeight: FontWeight.w500,
                            ),
                            const Spacer(),
                            CustomText(
                              text:
                                  widget
                                      .propertyListModelData
                                      ?.categoryId
                                      ?.name ??
                                  "",
                              fontWeight: FontWeight.w500,
                              color: AppColors.RED_COLOR,
                            ),
                          ],
                        ),
                      ),
                      CustomText(
                        text: widget.propertyListModelData?.description ?? "",
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Visibility(
                //   visible: widget.is_buttonShow!,
                //   child: Padding(
                //     padding: const EdgeInsets.all(screeen_padding.screenPadding),
                //     child: Builder(builder: (context) {
                //       return Consumer<CoreProvider>(builder: (context, val, _) {
                //         if (val.saveUnsaveVideoState == States.success) {
                //           Future.delayed(const Duration(milliseconds: 50))
                //               .then((value) {
                //             // Get.back();
                //             // if (widget.propertyListModelData!.isSaved == 0) {
                //             //   widget.propertyListModelData!.isSaved = 1;
                //             // } else {
                //             //   widget.propertyListModelData!.isSaved = 0;
                //             // }

                //             val.savedVideosListModelData?.data
                //                 ?.remove(widget.propertyListModelData!);
                //             Get.back();
                //             val.initState();
                //           });
                //         }
                //         return val.saveUnsaveVideoState == States.loading
                //             ? Row(
                //                 mainAxisAlignment: MainAxisAlignment.center,
                //                 crossAxisAlignment: CrossAxisAlignment.center,
                //                 children: const [
                //                   CircularProgressIndicator(
                //                     backgroundColor: AppColors.WHITE_COLOR,
                //                     color: AppColors.RED_COLOR,
                //                   )
                //                 ],
                //               )
                //             : CustomButton(
                //                 onclick: () {
                //                   val.saveUnsaveVideo({
                //                     "property_id":
                //                         widget.propertyListModelData!.Id,
                //                     "agent_id": authProvider!.userdata!.data!.Id
                //                   });
                //                 },
                //                 text: widget.propertyListModelData!.isSaved == 1
                //                     ? "Unsave"
                //                     : "Save to watch later");
                //       });
                //     }),
                //   ),
                // ),
              ],
            );
          },
        ),
      ),

      // bottomNavigationBar: ,
    );
  }

  Widget viedeo_player() {
    return Container(
      height: 0.25.sh,
      width: 1.sw,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: VideoPlayer(
          videoPath:
              dotenv.get("IMAGE_URL") +
              widget.propertyListModelData!.videos![0]!,
        ),
      ),
    );
  }
}
