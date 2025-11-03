// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:emmet/Modules/Home%20Module/Groups/models/joined_groups_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_group_model.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_app_existing_dialog.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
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

import '../../../data/core_module/provider/core_provider.dart';
import '../../Home/model/category_list_model.dart';
import '../../Home/model/property_list_model.dart';

class GroupScreen extends StatefulWidget {
  const GroupScreen({super.key});

  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myGroupList(MyGroupModel());
    });
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000)).then((value) {
      context.read<CoreProvider>().myGroupList(MyGroupModel());
    });

    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myGroupList(MyGroupModel());
      await context.read<CoreProvider>().getCategoryList(CategoryModel());

    });
    
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return val.myGroupsState == States.loading
              ? const Center(
                  child: CircularProgressIndicator(
                    backgroundColor: AppColors.WHITE_COLOR,
                    color: AppColors.RED_COLOR,
                  ),
                )
              : val.myGroupsModelData?.status == 0
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: "No groups found",
                          color: AppColors.BLACK_COLOR.withOpacity(0.5),
                        ),
                      ],
                    )
                  : SmartRefresher(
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
                            return groupCardWidget(
                                myGroupModelData:
                                    val.myGroupsModelData!.data![index],
                                groupname: AppStrings.groupnameList[index],
                                ontap: () {
                                  AppConstant.is_agent
                                      ? Get.toNamed(
                                          Paths.SPECIFIC_GROUP_SCREEN_ROUTE,
                                          arguments: [
                                              AppStrings.groupnameList[index],
                                              val.myGroupsModelData
                                                  ?.data?[index]
                                            ])
                                      : Get.toNamed(
                                          Paths
                                              .SPECIFIC_GROUP_SCREEN_CLIENT_ROUTE,
                                          arguments:
                                              AppStrings.groupnameList[index]);
                                },
                                onMenuTap: () {
                                  Utils.showCustomBottomSheet(
                                      context: context,
                                      bottomSheet: CustomTwoOpetionBottomSheet(
                                        // is_share: true,
                                        text1: AppStrings.EDIT_GROUP,
                                        path1: AssetPaths.EDIT_ICON,
                                        ontap1: () {
                                          Get.back();
                                          Get.toNamed(
                                              Paths.CREATE_GROUP_SCREEN_ROUTE,
                                              arguments: [
                                                AppStrings.EDIT_GROUP,
                                                val.myGroupsModelData!
                                                    .data![index]!
                                              ]);
                                        },
                                        text2: AppStrings.DELETE_GROUP,
                                        path2: AssetPaths.DELETE_ICON,
                                        ontap2: () {
                                          Get.back();
                                          showDialog(
                                              barrierDismissible: false,
                                              context: context,
                                              builder: (context) {
                                                return Consumer<CoreProvider>(
                                                    builder: (context, val, _) {
                                                  if (val.deleteGroupState ==
                                                      States.success) {
                                                    Future.delayed(
                                                            const Duration(
                                                                milliseconds:
                                                                    50))
                                                        .then((value) =>
                                                            Get.back());
                                                    val.myGroupsModelData?.data
                                                        ?.remove(val
                                                            .myGroupsModelData!
                                                            .data![index]!);
                                                    val.initState();
                                                  }
                                                  return val.deleteGroupState ==
                                                          States.loading
                                                      ? const Center(
                                                          child:
                                                              CircularProgressIndicator(
                                                            backgroundColor:
                                                                AppColors
                                                                    .WHITE_COLOR,
                                                            color: AppColors
                                                                .RED_COLOR,
                                                          ),
                                                        )
                                                      : CustomAppExitDialog(
                                                          text2:
                                                              AppStrings.DELETE,
                                                          message: AppStrings
                                                              .ARE_YOUR_SURE_DELETE_GROUP,
                                                          ontap: () {
                                                            val.deleteGroup({
                                                              "group_id": val
                                                                  .myGroupsModelData!
                                                                  .data![index]!
                                                                  .Id
                                                            });
                                                          });
                                                });
                                              });
                                        },
                                      ));
                                });
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 10);
                          },
                          itemCount: val.myGroupsModelData?.data?.length ?? 0),
                    );
        }),
      ),
    );
  }

  Widget groupCardWidget(
      {String? groupname,
      MyGroupModelData? myGroupModelData,
      required void Function()? onMenuTap,
      void Function()? ontap}) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp, left: 10.sp),
        decoration: BoxDecoration(
            color: AppColors.WHITE_COLOR,
            borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                      color: Colors.red,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(dotenv.get('IMAGE_URL') +
                            myGroupModelData!.groupImage.toString()),
                      ),
                      borderRadius: BorderRadius.circular(12)),
                ),
                Positioned(
                  bottom: 0,
                  // left: 0,
                  child: Container(
                    height: 50,
                    width: 90,
                    decoration: BoxDecoration(
                        // color: Colors.red,
                        image: const DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(AssetPaths.BOTTOM_DECORATION),
                        ),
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
              text: myGroupModelData?.categoryId?.name ?? '',
            )),
            IconButton(
                onPressed: onMenuTap, icon: const Icon(Icons.more_vert_rounded))
          ],
        ),
      ),
    );
  }
}

class GroupScreenClient extends StatefulWidget {
  const GroupScreenClient({super.key});

  @override
  State<GroupScreenClient> createState() => _GroupScreenClientState();
}

class _GroupScreenClientState extends State<GroupScreenClient> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().joinedGroupList({});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.WHITE_COLOR,
        elevation: 0.0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.BLACK_COLOR,
          ),
        ),
        title: const Text(
          "Groups",
          style: TextStyle(
            color: AppColors.BLACK_COLOR,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return val.joinedGroupMembersListState == States.loading
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    CircularProgressIndicator(
                      backgroundColor: AppColors.WHITE_COLOR,
                      color: AppColors.RED_COLOR,
                    ),
                  ],
                )
              : val.joinedGroupMembersListState == States.failure
                  ? Center(
                      child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: "No groups found",
                          fontsize: 1.1.sp,
                          color: AppColors.DARK_GREY_COLOR,
                        ),
                      ],
                    ))
                  : val.joinedGroupListModelData?.status == 0
                      ? Center(
                          child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: "No groups found",
                              fontsize: 15.sp,
                              color: AppColors.BLACK_COLOR.withOpacity(0.5),
                            ),
                          ],
                        ))
                      : ListView.separated(
                          itemBuilder: (context, index) {
                            return groupCardWidget(
                                groupname: AppStrings.groupnameList[index],
                                joinedGroupsListModelData:
                                    val.joinedGroupListModelData?.data?[index],
                                ontap: () {
                                  // AppConstant.is_agent?
                                  // Get.toNamed(Paths.SPECIFIC_GROUP_SCREEN_ROUTE,
                                  //     arguments: AppStrings.groupnameList[index]):
                                  Get.toNamed(
                                      Paths.SPECIFIC_GROUP_SCREEN_CLIENT_ROUTE,
                                      arguments: val.joinedGroupListModelData!
                                          .data![index]);
                                },
                                onMenuTap: () {
                                  Utils.showCustomBottomSheet(
                                      context: context,
                                      bottomSheet: AppConstant.is_agent
                                          ? CustomTwoOpetionBottomSheet(
                                              // is_share: true,
                                              text1: AppStrings.EDIT_GROUP,
                                              path1: AssetPaths.EDIT_ICON,
                                              ontap1: () {
                                                Get.back();
                                                Get.toNamed(
                                                    Paths
                                                        .CREATE_GROUP_SCREEN_ROUTE,
                                                    arguments:
                                                        AppStrings.EDIT_GROUP);
                                              },
                                              text2: AppStrings.DELETE_GROUP,
                                              path2: AssetPaths.DELETE_ICON,
                                              ontap2: () {
                                                Get.back();
                                                showDialog(
                                                    barrierDismissible: false,
                                                    context: context,
                                                    builder: (context) {
                                                      return Consumer<
                                                              CoreProvider>(
                                                          builder: (context,
                                                              val, _) {
                                                        if (val.deleteGroupState ==
                                                            States.success) {
                                                          Future.delayed(
                                                                  const Duration(
                                                                      milliseconds:
                                                                          50))
                                                              .then((value) {
                                                            Get.back();
                                                            Get.back();
                                                          });

                                                          val.myGroupsModelData
                                                              ?.data
                                                              ?.remove(val
                                                                  .joinedGroupListModelData
                                                                  ?.data?[index]);

                                                          // Toast_Message(
                                                          //     toastmsg:
                                                          //         "Group Deleted Successfully");
                                                        }
                                                        return val.deleteGroupState ==
                                                                States.loading
                                                            ? const CircularProgressIndicator(
                                                                backgroundColor:
                                                                    AppColors
                                                                        .WHITE_COLOR,
                                                                color: AppColors
                                                                    .RED_COLOR,
                                                              )
                                                            : CustomAppExitDialog(
                                                                text2:
                                                                    AppStrings
                                                                        .DELETE,
                                                                message: AppStrings
                                                                    .ARE_YOUR_SURE_DELETE_GROUP,
                                                                ontap: () {
                                                                  val.deleteGroup({
                                                                    "group_id": val
                                                                        .joinedGroupListModelData
                                                                        ?.data?[
                                                                            index]!
                                                                        .Id
                                                                  });
                                                                  // Get.back();
                                                                  // Toast_Message(
                                                                  //     toastmsg:
                                                                  //         "Group Deleted Successfully");
                                                                });
                                                      });
                                                    });
                                              },
                                            )
                                          : Consumer<CoreProvider>(
                                              builder: (context, val, _) {
                                              if (val.leaveGroupState ==
                                                  States.success) {
                                                val.initState();
                                                Future.delayed(const Duration(
                                                        milliseconds: 50))
                                                    .then((value) {
                                                  val.myGroupsModelData?.data
                                                      ?.remove(val
                                                          .joinedGroupListModelData
                                                          ?.data?[index]);
                                                  Get.back();
                                                  Get.back();
                                                });

                                                // Toast_Message(
                                                //     toastmsg:
                                                //         "Group Deleted Successfully");
                                              }
                                              return val.leaveGroupState ==
                                                      States.loading
                                                  ? Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: const [
                                                        CircularProgressIndicator(
                                                          backgroundColor:
                                                              AppColors
                                                                  .WHITE_COLOR,
                                                          color: AppColors
                                                              .RED_COLOR,
                                                        ),
                                                      ],
                                                    )
                                                  : CustomTwoOpetionBottomSheet(
                                                      // is_share: true,
                                                      text1: "Leave Group",
                                                      path1:
                                                          AssetPaths.GROUP_ICON,
                                                      ontap1: () {
                                                        val.leaveGroup({
                                                          "group_id": val
                                                              .joinedGroupListModelData
                                                              ?.data?[index]!
                                                              .Id
                                                        });

                                                        // Get.back();
                                                        // Get.snackbar("Alert",
                                                        //     "GHANTA Successfully");
                                                        // Get.toNamed(Paths.CREATE_GROUP_SCREEN_ROUTE,
                                                        //     arguments: AppStrings.EDIT_GROUP);
                                                      },
                                                      // text2: AppStrings.DELETE_GROUP,
                                                      // path2: AssetPaths.DELETE_ICON,
                                                      // ontap2: () {
                                                      //   Get.back();
                                                      //   showDialog(
                                                      //       barrierDismissible: false,
                                                      //       context: context,
                                                      //       builder: (context) {
                                                      //         return CustomAppExitDialog(
                                                      //             text2: AppStrings.DELETE,
                                                      //             message:
                                                      //                 AppStrings.ARE_YOUR_SURE_DELETE_GROUP,
                                                      //             ontap: () {
                                                      //               Get.back();
                                                      //               Toast_Message(
                                                      //                   toastmsg:
                                                      //                       "Group Deleted Successfully");
                                                      //             });
                                                      //       });
                                                      // },
                                                    );
                                            }));
                                });
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 10);
                          },
                          itemCount:
                              val.joinedGroupListModelData?.data?.length ?? 0);
        }),
      ),
    );
  }

  Widget groupCardWidget(
      {String? groupname,
      JoinedGroupsListModelData? joinedGroupsListModelData,
      required void Function()? onMenuTap,
      void Function()? ontap}) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp, left: 10.sp),
        decoration: BoxDecoration(
            color: AppColors.WHITE_COLOR,
            borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                      color: Colors.red,
                      image: joinedGroupsListModelData!.groupImage != null
                          ? DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(dotenv.get("IMAGE_URL") +
                                  joinedGroupsListModelData!.groupImage!),
                            )
                          : const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(
                                AssetPaths.PROEPRTY_IMAGE,
                              ),
                            ),
                      borderRadius: BorderRadius.circular(12)),
                ),
                Positioned(
                  bottom: 0,
                  // left: 0,
                  child: Container(
                    height: 50,
                    width: 90,
                    decoration: BoxDecoration(
                        // color: Colors.red,
                        image: const DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(AssetPaths.BOTTOM_DECORATION),
                        ),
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
              text: joinedGroupsListModelData?.categoryId?.name ?? "",
            )),
            IconButton(
                onPressed: onMenuTap, icon: const Icon(Icons.more_vert_rounded))
          ],
        ),
      ),
    );
  }
}
