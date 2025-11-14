import 'dart:developer';

import 'package:emmet/Modules/Auth/login/widgets/sign_in_form.dart';
import 'package:emmet/Modules/Auth/login/widgets/sign_in_with_phone_form.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/saved_videos_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/view/save_to_watch_later_screen.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/property_display_card.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/app_logo.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../utils/app_color.dart';
import '../../../Auth/bloc/provider/auth_provider.dart';
import '../../../data/core_module/provider/core_provider.dart';
import '../model/property_list_model.dart';

class SavedVideosListScreen extends StatefulWidget {
  const SavedVideosListScreen({Key? key}) : super(key: key);

  @override
  State<SavedVideosListScreen> createState() => _SavedVideosListScreenState();
}

class _SavedVideosListScreenState extends State<SavedVideosListScreen> {
  String? title;
  AuthProvider? authProvider;
  @override
  void initState() {
    title = Get.arguments;
    // TODO: implement initState
    authProvider = context.read<AuthProvider>();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().savedVideoLists({});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        // AppConstant.is_agent=false;
        Get.back();
      },
      title: "Saved Videos",
      // is_registration: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: screeen_padding.screenPadding,
        ),
        child: Consumer<CoreProvider>(
          builder: (context, val, _) {
            if (val.savedVideosListState == States.success) {
              val.initState();
            }
            return val.savedVideosListState == States.loading
                ? const Center(
                  child: CircularProgressIndicator(
                    backgroundColor: AppColors.WHITE_COLOR,
                    color: AppColors.RED_COLOR,
                  ),
                )
                : val.savedVideosListModelData?.status == 0
                ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomText(
                      text: "No Saved Videos found",
                      color: AppColors.BLACK_COLOR.withOpacity(0.5),
                    ),
                  ],
                )
                : ListView.separated(
                  itemBuilder: (context, index) {
                    return PropertyDisplayCard(
                      propertyListModelData:
                          val.savedVideosListModelData?.data?[index],
                      index: index,
                      showUserInfo: !AppConstant.is_agent,
                      ontapMore: () {
                        // Utils.showCustomBottomSheet(
                        //     context: context,
                        //     bottomSheet: CustomTwoOpetionBottomSheet(
                        //       // is_share: true,
                        //       text1: title == null
                        //           ? AppStrings.SAVE_VIDEO
                        //           : AppStrings.UNSAVE_VIDEO,
                        //       path1: title == null
                        //           ? AssetPaths.SAVE_VIDEO_ICON
                        //           : AssetPaths.UNSAVE_VIDEO_ICON,
                        //       ontap1: () {
                        //         log(title.toString());
                        //         title == AppStrings.SAVED_VIDEO
                        //             ? Toast_Message(
                        //                 toastmsg:
                        //                     "Video Unsaved Successfully")
                        //             : Toast_Message(
                        //                 toastmsg: "Video Saved Successfully");
                        //         Get.back();

                        //         // showDialog(
                        //         //     barrierDismissible: false,
                        //         //     context: context,
                        //         //     builder: (context) {
                        //         //       return CustomAppExitDialog(
                        //         //           text2: AppStrings.DELETE,
                        //         //           message: AppStrings
                        //         //               .ARE_YOUR_SURE_DELETE_VIDEO,
                        //         //           ontap: () {
                        //         //             Get.back();
                        //         //             Toast_Message(
                        //         //                 toastmsg: "Video Deleted Successfully");
                        //         //           });
                        //         //     });
                        //       },
                        //     ));

                        // print("object");
                        Utils.showCustomBottomSheet(
                          context: context,
                          bottomSheet: Consumer<CoreProvider>(
                            builder: (context, val, _) {
                              if (val.saveUnsaveVideoState == States.success) {
                                val.initState();
                                // if (val.propertydata!.data![index]!
                                //         .isSaved ==
                                //     0) {
                                //   val.propertydata!.data![index]!
                                //       .isSaved = 1;
                                // } else {
                                //   val.propertydata!.data![index]!
                                //       .isSaved = 0;
                                // }
                                // Toast_Message(
                                //     toastmsg:
                                //         "Video Saved Successfully");
                                Get.back();
                              }
                              return val.saveUnsaveVideoState == States.loading
                                  ? const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      CircularProgressIndicator(
                                        backgroundColor: AppColors.WHITE_COLOR,
                                        color: AppColors.RED_COLOR,
                                      ),
                                    ],
                                  )
                                  : CustomTwoOpetionBottomSheet(
                                    // is_share: true,
                                    text1:
                                        val
                                                    .propertydata!
                                                    .data![index]!
                                                    .isSaved ==
                                                0
                                            ? AppStrings.SAVE_VIDEO
                                            : "Unsave Video",
                                    path1: AssetPaths.SAVE_VIDEO_ICON,
                                    ontap1: () {
                                      // Toast_Message(
                                      //     toastmsg:
                                      //         "Video Saved Successfully");
                                      // Get.back();
                                      print(authProvider!.userdata!.data!.Id);
                                      val.saveUnsaveVideo({
                                        "property_id":
                                            val.propertydata!.data![index]!.Id,
                                        "agent_id":
                                            authProvider!.userdata!.data!.Id,
                                      });

                                      // showDialog(
                                      //     barrierDismissible: false,
                                      //     context: context,
                                      //     builder: (context) {
                                      //       return CustomAppExitDialog(
                                      //           text2: AppStrings.DELETE,
                                      //           message: AppStrings
                                      //               .ARE_YOUR_SURE_DELETE_VIDEO,
                                      //           ontap: () {
                                      //             Get.back();
                                      //             Toast_Message(
                                      //                 toastmsg: "Video Deleted Successfully");
                                      //           });
                                      //     });
                                    },
                                  );
                            },
                          ),
                        );

                        print("object");
                      },
                      child:
                          title == null
                              ? null
                              : SaveToWatchLaterScreen(is_buttonShow: false),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 20);
                  },
                  itemCount: val.savedVideosListModelData?.data?.length ?? 0,
                );
          },
        ),
      ),
    );
  }
}
