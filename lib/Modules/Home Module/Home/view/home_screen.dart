import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/category_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/property_list_model.dart';
import 'package:emmet/Modules/Subscription/model/subscription_model.dart';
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
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../services/network/dynamic_link.dart';
import '../../../../utils/app_color.dart';
import '../../../data/core_module/provider/core_provider.dart';
import '../widget/property_display_card.dart';
// import 'data/property_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AuthProvider? authProvider;
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (AppConstant.is_agent) {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
          await context.read<CoreProvider>().getCategoryList(CategoryModel());
          await context
              .read<CoreProvider>()
              .getPropertyList(PropertyListModel());
        });
      } else {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
          await context.read<CoreProvider>().getCategoryList(CategoryModel());
          await context
              .read<CoreProvider>()
              .getUserPropertyList(PropertyListModel());
        });
      }
    });
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000))
        .then((value) async {
      if (AppConstant.is_agent) {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
          await context.read<CoreProvider>().getCategoryList(CategoryModel());
          await context
              .read<CoreProvider>()
              .getPropertyList(PropertyListModel());
        });
      } else {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
          await context.read<CoreProvider>().getCategoryList(CategoryModel());
          await context
              .read<CoreProvider>()
              .getUserPropertyList(PropertyListModel());
        });
      }
    });

    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    // TODO: implement initState

    authProvider = context.read<AuthProvider>();

    if (AppConstant.is_agent) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
        await context.read<CoreProvider>().getCategoryList(CategoryModel());
        await context.read<CoreProvider>().getPropertyList(PropertyListModel());
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
        await context.read<CoreProvider>().getCategoryList(CategoryModel());
        await context
            .read<CoreProvider>()
            .getUserPropertyList(PropertyListModel());
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CoreProvider>(builder: (context, val, _) {
      if (val.propertyListState == States.success) {
        val.initState();
      }

      return val.propertyListState == States.loading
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
          : val.propertyListState == States.failure
              ? Center(
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomText(
                      text: "No property found",
                      fontsize: 1.1.sp,
                      color: AppColors.DARK_GREY_COLOR,
                    ),
                  ],
                ))
              : val.propertydata?.status == 0
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: "No property found",
                          color: AppColors.BLACK_COLOR.withOpacity(0.5),
                        ),
                      ],
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: screeen_padding.screenPadding),
                      child: SmartRefresher(
                        enablePullDown: true,
                        enablePullUp: false,
                        controller: _refreshController,
                        onRefresh: _onRefresh,
                        primary: false,
                        onLoading: _onLoading,
                        header: const WaterDropMaterialHeader(
                          backgroundColor: AppColors.RED_COLOR,
                          color: AppColors.WHITE_COLOR,
                        ),
                        child: ListView.separated(
                            itemBuilder: (context, index) {
                              return PropertyDisplayCard(
                                index: index,
                                showUserInfo: !AppConstant.is_agent,
                                propertyListModelData:
                                    val.propertydata?.data?[index],

                                // hasMenuButton: true,
                                ontapMore: () async {
                                  // String? shareUrl;
                                  // await DynamicLinkProvider()
                                  //     .createLink(
                                  //         refCode: "asfaf234234",
                                  //         propertyId: val
                                  //             .propertydata
                                  //             ?.data?[index]?.Id
                                  //             )
                                  //     .then((value) {
                                  //   shareUrl = value.toString();
                                  //
                                  //   print(shareUrl);
                                  // });
                                  Utils.showCustomBottomSheet(
                                      context: context,
                                      bottomSheet: Consumer<CoreProvider>(
                                          builder: (context, val, _) {
                                        if (val.saveUnsaveVideoState ==
                                            States.success) {
                                          val.initState();
                                          if (val.propertydata!.data![index]!
                                                  .isSaved ==
                                              0) {
                                            val.propertydata!.data![index]!
                                                .isSaved = 1;
                                          } else {
                                            val.propertydata!.data![index]!
                                                .isSaved = 0;
                                          }
                                          // Toast_Message(
                                          //     toastmsg:
                                          //         "Video Saved Successfully");
                                          Get.back();
                                        }
                                        return val.saveUnsaveVideoState ==
                                                States.loading
                                            ? const Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  CircularProgressIndicator(
                                                    backgroundColor:
                                                        AppColors.WHITE_COLOR,
                                                    color: AppColors.RED_COLOR,
                                                  ),
                                                ],
                                              )
                                            : CustomTwoOpetionBottomSheet(
                                                is_share: true,
                                                text1: val
                                                            .propertydata!
                                                            .data![index]!
                                                            .isSaved ==
                                                        0
                                                    ? AppStrings.SAVE_VIDEO
                                                    : "Unsave Video",
                                                path1:
                                                    AssetPaths.SAVE_VIDEO_ICON,
                                                shareUrl: val.propertydata?.data?[index]?.videoUrl??"",

                                                ontap1: () {
                                                  // Toast_Message(
                                                  //     toastmsg:
                                                  //         "Video Saved Successfully");
                                                  // Get.back();
                                                  print(authProvider!
                                                      .userdata!.data!.Id);
                                                  val.saveUnsaveVideo({
                                                    "property_id": val
                                                        .propertydata!
                                                        .data![index]!
                                                        .Id,
                                                    "agent_id": authProvider!
                                                        .userdata!.data!.Id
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
                                      }));

                                  print("object");
                                },
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(height: 20);
                            },
                            itemCount: val.propertydata?.data?.length ?? 0),
                      ));
    });
  }
}
