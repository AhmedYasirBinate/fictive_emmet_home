import 'package:emmet/Modules/Home%20Module/Home/model/property_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/small_video_card.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/video_avtar.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/video_player.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/video_player_dialoge.dart';
import 'package:emmet/services/network/dynamic_link.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class PropertyDetails extends StatefulWidget {
  String? id;
  PropertyDetails({super.key, this.propertyListModelData, this.id});
  dynamic propertyListModelData;

  @override
  State<PropertyDetails> createState() => _PropertyDetailsState();
}

class _PropertyDetailsState extends State<PropertyDetails> {
  // final Property property;

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      print(widget.id);
      await context.read<CoreProvider>().propertyDetail(
          {'id': widget.id ?? widget.propertyListModelData?.Id.toString()});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    print("huzaifa property detail");
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: widget.propertyListModelData?.name ?? '',
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: SingleChildScrollView(
          child: Consumer<CoreProvider>(builder: (context, val, _) {
            return val.propertyDetailStates == States.loading
                ? const Center(
                    child: CircularProgressIndicator(
                      backgroundColor: AppColors.WHITE_COLOR,
                      color: AppColors.RED_COLOR,
                    ),
                  )
                : val.propertyDetailModelData != null
                    ? Column(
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
                                            val.propertyDetailModelData!.data!
                                                .videos![0]
                                                .toString(),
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
                                  text:
                                      val.propertyDetailModelData?.data?.name ??
                                          '',
                                  fontWeight: FontWeight.normal,
                                  fontsize: 16.sp,
                                ),
                              ),

                              ///Category
                              CustomText(
                                text: val.propertyDetailModelData?.data
                                        ?.categoryId?.name ??
                                    "",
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
                            text: val.propertyDetailModelData?.data
                                    ?.description ??
                                "",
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
                            onclick: () async {
                              // String? shareUrl;
                              // await DynamicLinkProvider()
                              //     .createLink(
                              //         refCode: "asfaf234234",
                              //         propertyId:
                              //             val.propertyDetailModelData?.data?.Id)
                              //     .then((value) {
                              //   shareUrl = value.toString();
                              //
                              //   print(shareUrl);
                              // });
                              Utils.showCustomBottomSheet(
                                  context: context,
                                  bottomSheet: CustomTwoOpetionBottomSheet(
                                    // is_share: true,
                                    text1: AppStrings.SHARE_TO_GROUP,
                                    path1: AssetPaths.GROUP_ICON,
                                    ontap1: () {
                                      context.read<CoreProvider>().propertyId =
                                          widget.propertyListModelData?.Id;
                                      Get.toNamed(
                                          Paths.SHARE_TO_GROUP_SCREEN_ROUTE);
                                    },
                                    text2: AppStrings.SHARE_TO_CLIENT,
                                    path2: AssetPaths.MY_CLIENT_ICON,
                                    ontap2: () {
                                      context.read<CoreProvider>().propertyId =
                                          widget.propertyListModelData?.Id;
                                      Get.toNamed(
                                          Paths.SHARE_TO_CLIENT_SCREEN_ROUTE);
                                    },
                                    // shareUrl: shareUrl,
                                    shareUrl: val.propertyDetailModelData!.data!.videoUrl.toString(),
                                    videoURL: dotenv.get("IMAGE_URL") +
                                        widget
                                            .propertyListModelData!.videos![0]!,
                                    // videoURL:shareUrl ,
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
                                                title: val
                                                        .propertyDetailModelData
                                                        ?.data
                                                        ?.name ??
                                                    "",
                                                videoPath: dotenv
                                                        .get("IMAGE_URL") +
                                                    val.propertyDetailModelData!
                                                        .data!.videos![index]!,
                                              );
                                            });
                                      },
                                      child: SmallVideoCard(
                                        imageUrl: dotenv.get("IMAGE_URL") +
                                            val.propertyDetailModelData!.data!
                                                .thunmbnail![index]!,
                                      ));
                                },
                                separatorBuilder: (context, index) {
                                  return const SizedBox(
                                    width: 10,
                                  );
                                },
                                itemCount: val.propertyDetailModelData?.data
                                        ?.videos?.length ??
                                    0),
                          )
                        ],
                      )
                    : const SizedBox();
          }),
        ),
      ),
    );
  }
}
