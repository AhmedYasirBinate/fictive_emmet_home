import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../services/network/dynamic_link.dart';

class VideoAvatar extends StatelessWidget {
  VideoAvatar(
      {super.key,
      required this.height,
      this.showCategoryAndShare = true,
      this.videoURL,
      required this.imageURL,
      this.propertyId,
        this.shareUrl,
      this.category});
  final double height;
  final bool showCategoryAndShare;
  String? category, videoURL, propertyId, imageURL,shareUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: height,
          decoration: BoxDecoration(
              color: Colors.red,
              image: imageURL != null
                  ? DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(dotenv.get("IMAGE_URL") + imageURL!),
                    )
                  : const DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(
                        AssetPaths.PROEPRTY_IMAGE,
                      ),
                    ),
              borderRadius: BorderRadius.circular(16)),
        ),
        Positioned(
          right: 0,
          left: 0,
          bottom: 0,
          child: Container(
            height: height,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.RED_COLOR.withOpacity(.01),
                      AppColors.RED_COLOR.withOpacity(.7)
                    ]),
                borderRadius: const BorderRadius.only(

                    // topLeft: Radius.circular(90),
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12))),
          ),
        ),
        showCategoryAndShare
            ? Positioned(
                bottom: 20,
                left: 12,
                child: CustomText(
                  text: category ?? '',
                  color: AppColors.WHITE_COLOR,
                  fontsize: 17,
                ))
            : const SizedBox.shrink(),
        showCategoryAndShare
            ? AppConstant.is_agent == true
                ? Positioned(
                    bottom: 15,
                    right: 20,
                    // left: 0,
                    child: GestureDetector(
                      onTap: ()async {
                        // String? shareUrl;
                        // await DynamicLinkProvider()
                        //     .createLink(refCode: "asfaf234234",propertyId:propertyId )
                        //     .then((value) {
                        //       if(AppConstant.is_agent){
                        //         shareUrl = value.toString();
                        //
                        //       }
                        //
                        //   print(shareUrl);
                        // });
                        Utils.showCustomBottomSheet(
                            context: context,
                            bottomSheet: CustomTwoOpetionBottomSheet(
                              is_share:     AppConstant.is_agent,
                              text1: AppStrings.SHARE_TO_GROUP,
                              path1: AssetPaths.GROUP_ICON,
                              shareUrl: shareUrl,
                              ontap1: () {
                                context.read<CoreProvider>().propertyId =
                                    propertyId;
                                print(propertyId);
                                Get.back();

                                Get.toNamed(Paths.SHARE_TO_GROUP_SCREEN_ROUTE);
                              },
                              text2: AppStrings.SHARE_TO_CLIENT,
                              path2: AssetPaths.MY_CLIENT_ICON,
                              ontap2: () {
                                context.read<CoreProvider>().propertyId =
                                    propertyId;
                                print(propertyId);
                                Get.back();
                                context.read<CoreProvider>().propertyId =
                                    propertyId!;
                                Get.toNamed(Paths.SHARE_TO_CLIENT_SCREEN_ROUTE);
                              },
                            ));
                      },
                      child: Image.asset(
                        AssetPaths.FORWARD_ICON,
                        height: 30,
                        width: 30,
                        fit: BoxFit.cover,
                      ),
                    ))
                : const SizedBox.shrink()
            : const SizedBox(),
        Positioned(
            // bottom: 15,
            right: 0,
            left: 0,
            bottom: 0,
            top: 0,
            // left: 0,
            child: Center(
              child: Image.asset(
                AssetPaths.PLAY_ICON,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            )),
      ],
    );
  }
}

class VideoAvatarClient extends StatelessWidget {
  const VideoAvatarClient(
      {super.key, required this.height, this.showCategoryAndShare = true});
  final double height;
  final bool showCategoryAndShare;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: height,
          decoration: BoxDecoration(
              color: Colors.red,
              image: const DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  AssetPaths.PROEPRTY_IMAGE,
                ),
              ),
              borderRadius: BorderRadius.circular(16)),
        ),
        Positioned(
          right: 0,
          left: 0,
          bottom: 0,
          child: Container(
            height: height,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.RED_COLOR.withOpacity(.01),
                      AppColors.RED_COLOR.withOpacity(.7)
                    ]),
                borderRadius: const BorderRadius.only(

                    // topLeft: Radius.circular(90),
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12))),
          ),
        ),
        showCategoryAndShare
            ? Positioned(
                bottom: 20,
                left: 12,
                child: CustomText(
                  text: 'Lorem Ipsum Category',
                  color: AppColors.WHITE_COLOR,
                  fontsize: 17,
                ))
            : const SizedBox.shrink(),
        // showCategoryAndShare
        //     ? Positioned(
        //         bottom: 15,
        //         right: 20,
        //         // left: 0,
        //         child: GestureDetector(
        //           onTap: () {
        //             Utils.showCustomBottomSheet(
        //                 context: context,
        //                 bottomSheet: CustomTwoOpetionBottomSheet(
        //                   // is_share: true,
        //                   text1: AppStrings.SHARE_TO_GROUP,
        //                   path1: AssetPaths.GROUP_ICON,
        //                   ontap1: () {
        //                                         Get.back();
        //
        //                     Get.toNamed(Paths.SHARE_TO_GROUP_SCREEN_ROUTE);
        //                   },
        //                   text2: AppStrings.SHARE_TO_CLIENT,
        //                   path2: AssetPaths.MY_CLIENT_ICON,
        //                   ontap2: () {
        //                                         Get.back();
        //
        //                     Get.toNamed(Paths.SHARE_TO_CLIENT_SCREEN_ROUTE);
        //                   },
        //                 ));
        //           },
        //           child: Image.asset(
        //             AssetPaths.FORWARD_ICON,
        //             height: 30,
        //             width: 30,
        //             fit: BoxFit.cover,
        //           ),
        //         ))
        //     : const SizedBox(),
        Positioned(
            // bottom: 15,
            right: 0,
            left: 0,
            bottom: 0,
            top: 0,
            // left: 0,
            child: Center(
              child: Image.asset(
                AssetPaths.PLAY_ICON,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            )),
      ],
    );
  }
}
