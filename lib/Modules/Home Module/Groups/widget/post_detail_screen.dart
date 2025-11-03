import 'package:emmet/Modules/Home%20Module/Groups/models/groups_post_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/saved_videos_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/property_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/small_video_card.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/video_avtar.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/video_player.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/video_player_dialoge.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PostDetails extends StatefulWidget {
  PostDetails({super.key, this.groupPostsModelData});
  GroupPostsModelData? groupPostsModelData;

  @override
  State<PostDetails> createState() => _PostDetailsState();
}

class _PostDetailsState extends State<PostDetails> {
  // final Property property;

@override
  void dispose() {
    // TODO: implement dispose
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: widget.groupPostsModelData?.name ?? '',
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                      height: 0.25.sh,
                      width: 1.sw,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10)),
                      // decoration: widget.video_player == false
                      //     ? BoxDecoration(
                      //         color: Colors.blue.shade900,
                      //         image: DecorationImage(
                      //             fit: BoxFit.cover,
                      //             opacity: widget.is_video == true ? 0.6 : 1,
                      //             image: AssetImage(AssetPaths.POST)))
                      //     : null,
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: VideoPlayer(
                            videoPath: dotenv.get("IMAGE_URL") +
                                widget.groupPostsModelData!.videos![0].toString(),
                          ))),
                  // widget.is_video == true
                  //     ? Positioned(
                  //         left: 0.44.sw,
                  //         top: 0.12.sh,
                  //         child: Image.asset(
                  //           AssetPaths.PLAY_ICON,
                  //           scale: 5,
                  //         ))
                  //     : SizedBox.shrink(),
                  // widget.is_video == true
                  //     ? Positioned(
                  //         bottom: 10.h,
                  //         right: 10.w,
                  //         child: Image.asset(
                  //           AssetPaths.VOLUME_ICON,
                  //           scale: 5,
                  //         ))
                  //     : SizedBox.shrink(),
                ],
              ),
              // VideoAvatar(
              //   height: size.height / 3,
              //   showCategoryAndShare: false,
              // ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ///Title
                  Expanded(
                    child: CustomText(
                      text: widget.groupPostsModelData?.name ?? '',
                      fontWeight: FontWeight.normal,
                      fontsize: 16.sp,
                    ),
                  ),

                  ///Category
                  CustomText(
                    text: widget.groupPostsModelData?.categoryId?.name ?? "",
                    fontWeight: FontWeight.normal,
                    color: AppColors.RED_COLOR,
                    fontsize: 15.sp,
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              CustomText(
                text: widget.groupPostsModelData?.description ?? "",
                // 'Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum  ',
                fontWeight: FontWeight.normal,
              ),

              const SizedBox(
                height: 20,
              ),

              /// Share Custom Button

              CustomButton(
                text: AppStrings.SHARE,
                color: AppColors.RED_COLOR,
                textcolor: AppColors.WHITE_COLOR,
                onclick: () {
                  Utils.showCustomBottomSheet(
                      context: context,
                      bottomSheet: CustomTwoOpetionBottomSheet(
                        // is_share: true,
                        text1: AppStrings.SHARE_TO_GROUP,
                        path1: AssetPaths.GROUP_ICON,
                        ontap1: () {
                          Get.toNamed(Paths.SHARE_TO_GROUP_SCREEN_ROUTE);
                        },
                        text2: AppStrings.SHARE_TO_CLIENT,
                        path2: AssetPaths.MY_CLIENT_ICON,
                        ontap2: () {
                          Get.toNamed(Paths.SHARE_TO_CLIENT_SCREEN_ROUTE);
                        },
                        videoURL: dotenv.get("IMAGE_URL") +
                            widget.groupPostsModelData!.videos![0]!,
                        is_share: false,
                      ));
                },
              ),

              // Center(
              //   child: Container(
              //     height: 50,
              //     width: 0.9.sw,
              //     decoration: BoxDecoration(
              //         color: AppColors.RED_COLOR,
              //         borderRadius: BorderRadius.circular(50)),
              //     child: const Center(
              //         child: Text(
              //       'Share',
              //       style: TextStyle(color: Colors.white),
              //     )),
              //   ),
              // ),

              const SizedBox(
                height: 30,
              ),

              SizedBox(
                height: size.height * .12,
                width: size.width,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return VideoPlayerDialoge(
                                    title: widget.groupPostsModelData?.name ?? "",
                                    videoPath:
                                        widget.groupPostsModelData?.videos?[index] ??
                                            "",
                                  );
                                });
                          },
                          child:  SmallVideoCard(
                            imageUrl: dotenv.get("IMAGE_URL") +    widget.groupPostsModelData!.thunmbnail![index].toString(),
                          ));
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        width: 10,
                      );
                    },
                    itemCount: widget.groupPostsModelData?.videos?.length ?? 0),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class SavedPostVideosDetails extends StatelessWidget {
  SavedPostVideosDetails({super.key, this.savedVideosModelData});
  SavedVideosModelData? savedVideosModelData;
  // final Property property;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: savedVideosModelData?.name ?? '',
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                      height: 0.25.sh,
                      width: 1.sw,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10)),
                      // decoration: widget.video_player == false
                      //     ? BoxDecoration(
                      //         color: Colors.blue.shade900,
                      //         image: DecorationImage(
                      //             fit: BoxFit.cover,
                      //             opacity: widget.is_video == true ? 0.6 : 1,
                      //             image: AssetImage(AssetPaths.POST)))
                      //     : null,
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: VideoPlayer(
                            videoPath: dotenv.get("IMAGE_URL") +
                                savedVideosModelData!.videos![0].toString(),
                          ))),
                  // widget.is_video == true
                  //     ? Positioned(
                  //         left: 0.44.sw,
                  //         top: 0.12.sh,
                  //         child: Image.asset(
                  //           AssetPaths.PLAY_ICON,
                  //           scale: 5,
                  //         ))
                  //     : SizedBox.shrink(),
                  // widget.is_video == true
                  //     ? Positioned(
                  //         bottom: 10.h,
                  //         right: 10.w,
                  //         child: Image.asset(
                  //           AssetPaths.VOLUME_ICON,
                  //           scale: 5,
                  //         ))
                  //     : SizedBox.shrink(),
                ],
              ),
              // VideoAvatar(
              //   height: size.height / 3,
              //   showCategoryAndShare: false,
              // ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ///Title
                  Expanded(
                    child: CustomText(
                      text: savedVideosModelData?.name ?? '',
                      fontWeight: FontWeight.normal,
                      fontsize: 16.sp,
                    ),
                  ),

                  ///Category
                  CustomText(
                    text: savedVideosModelData?.categoryId?.name ?? "",
                    fontWeight: FontWeight.normal,
                    color: AppColors.RED_COLOR,
                    fontsize: 15.sp,
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              CustomText(
                text: savedVideosModelData?.description ?? "",
                // 'Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum Lorem Ispum  ',
                fontWeight: FontWeight.normal,
              ),

              const SizedBox(
                height: 20,
              ),

              /// Share Custom Button

              CustomButton(
                text: AppStrings.SHARE,
                color: AppColors.RED_COLOR,
                textcolor: AppColors.WHITE_COLOR,
                onclick: () {
                  Utils.showCustomBottomSheet(
                      context: context,
                      bottomSheet: CustomTwoOpetionBottomSheet(
                        // is_share: true,
                        text1: AppStrings.SHARE_TO_GROUP,
                        path1: AssetPaths.GROUP_ICON,
                        ontap1: () {
                          Get.toNamed(Paths.SHARE_TO_GROUP_SCREEN_ROUTE);
                        },
                        text2: AppStrings.SHARE_TO_CLIENT,
                        path2: AssetPaths.MY_CLIENT_ICON,
                        ontap2: () {
                          Get.toNamed(Paths.SHARE_TO_CLIENT_SCREEN_ROUTE);
                        },
                        videoURL: dotenv.get("IMAGE_URL") +
                            savedVideosModelData!.videos![0]!,
                        is_share: true,
                      ));
                },
              ),

              // Center(
              //   child: Container(
              //     height: 50,
              //     width: 0.9.sw,
              //     decoration: BoxDecoration(
              //         color: AppColors.RED_COLOR,
              //         borderRadius: BorderRadius.circular(50)),
              //     child: const Center(
              //         child: Text(
              //       'Share',
              //       style: TextStyle(color: Colors.white),
              //     )),
              //   ),
              // ),

              const SizedBox(
                height: 30,
              ),

              SizedBox(
                height: size.height * .12,
                width: size.width,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return VideoPlayerDialoge(
                                    title: savedVideosModelData?.name ?? "",
                                    videoPath:
                                        savedVideosModelData?.videos?[index] ??
                                            "",
                                  );
                                });
                          },
                          child:  SmallVideoCard(
                            imageUrl: dotenv.get("IMAGE_URL") +    savedVideosModelData!.thunmbnail![index].toString(),
                          ));
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        width: 10,
                      );
                    },
                    itemCount: savedVideosModelData?.videos?.length ?? 0),
              )
            ],
          ),
        ),
      ),
    );
  }
}
