import 'package:emmet/Modules/Home%20Module/Groups/models/groups_post_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/joined_groups_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_group_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/widget/post_display_card.dart';
import 'package:emmet/Modules/Home%20Module/Home/widget/property_display_card.dart';
import 'package:emmet/Modules/Profile/widget/profile_picture_widget.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_app_existing_dialog.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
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

class SpecificGroupScreen extends StatefulWidget {
  const SpecificGroupScreen({Key? key}) : super(key: key);

  @override
  State<SpecificGroupScreen> createState() => _SpecificGroupScreenState();
}

class _SpecificGroupScreenState extends State<SpecificGroupScreen> {
  final List<String> menuItems = [
    AppStrings.GROUP_MEMBER,
    AppStrings.EDIT_GROUP,
    AppStrings.DELETE_GROUP,
  ];
  MyGroupModelData? _myGroupModelData;

  @override
  void initState() {
    // TODO: implement initState
    _myGroupModelData = Get.arguments[1];
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context
          .read<CoreProvider>()
          .groupPostsList({"group_id": _myGroupModelData!.Id});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: AppColors.HOME_BACKGROUND_COLOR,

      body: SafeArea(
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: screeen_padding.screenPadding, vertical: 10.h),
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
                    SizedBox(
                      width: 10.w,
                    ),
                    ProfilePictureWidget(
                        size: 40,
                        // upload_icon: false,
                        is_pickImage: false,
                        // setFile: _setFile,
                        // profileImage: _profileImage,
                        profileImageUrl:
                            _myGroupModelData!.groupImage.toString(),
                        assetPath: AssetPaths.PROEPRTY_IMAGE,
                        borderWidth: 1),
                    SizedBox(width: 10.w),
                    CustomText(
                      text: _myGroupModelData?.categoryId?.name ?? "",
                    ),
                    const Spacer(),
                    PopupMenuButton<String>(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.sp)),
                      itemBuilder: (BuildContext context) {
                        return menuItems.map((String item) {
                          return PopupMenuItem<String>(
                            value: item,
                            child: Column(
                              children: [
                                CustomText(
                                  text: item,
                                ),
                                const Divider()
                              ],
                            ),
                          );
                        }).toList();
                      },
                      onSelected: (String selectedItem) {
                        if (selectedItem == AppStrings.GROUP_MEMBER) {
                          Get.toNamed(Paths.GROUP_MEMBER_SCREEN_ROUTE,
                              arguments: _myGroupModelData);
                        } else if (selectedItem == AppStrings.EDIT_GROUP) {
                          Get.toNamed(Paths.CREATE_GROUP_SCREEN_ROUTE,
                              arguments: [
                                AppStrings.EDIT_GROUP,
                                _myGroupModelData
                              ]);
                        } else {
                          showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (context) {
                                return Consumer<CoreProvider>(
                                    builder: (context, val, _) {
                                  if (val.deleteGroupState == States.success) {
                                    Future.delayed(
                                            const Duration(milliseconds: 50))
                                        .then((value) {
                                      Get.back();
                                      Get.back();
                                    });

                                    val.myGroupsModelData?.data
                                        ?.remove(_myGroupModelData);

                                    // Toast_Message(
                                    //     toastmsg:
                                    //         "Group Deleted Successfully");
                                  }
                                  return val.deleteGroupState == States.loading
                                      ? const CircularProgressIndicator(
                                          backgroundColor:
                                              AppColors.WHITE_COLOR,
                                          color: AppColors.RED_COLOR,
                                        )
                                      : CustomAppExitDialog(
                                          text2: AppStrings.DELETE,
                                          message: AppStrings
                                              .ARE_YOUR_SURE_DELETE_GROUP,
                                          showProgressBar:
                                              val.deleteGroupState ==
                                                      States.loading
                                                  ? true
                                                  : false,
                                          ontap: () {
                                            val.deleteGroup({
                                              "group_id": _myGroupModelData?.Id
                                            });
                                          });
                                });
                              });
                        }
                        // Handle the selected item here
                        print('Selected: $selectedItem');
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: screeen_padding.screenPadding),
                  child: Consumer<CoreProvider>(builder: (context, val, _) {
                    return ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return PostDisplayCard(
                            index: index,
                            groupPostsModelData:
                                val.groupPostListModelData!.data![index],
                            // showUserInfo: (index % 2 == 0),
                            hasMenuButton: true,
                            ontapMore: () {
                              print("object");

                              Utils.showCustomBottomSheet(
                                  context: context,
                                  bottomSheet: CustomTwoOpetionBottomSheet(
                                    // is_share: true,
                                    text1: AppStrings.DELETE_VIDEO,
                                    path1: AssetPaths.DELETE_ICON,
                                    ontap1: () {
                                      Get.back();

                                      showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (context) {
                                            return Consumer<CoreProvider>(
                                                builder: (context, val, _) {
                                              if (val.deleteGroupPoststate ==
                                                  States.success) {
                                                Future.delayed(const Duration(
                                                        milliseconds: 50))
                                                    .then(
                                                        (value) => Get.back());
                                                val.initState();
                                                val.groupPostListModelData?.data
                                                    ?.remove(val
                                                        .groupPostListModelData!
                                                        .data![index]!);
                                              }
                                              return val.deleteGroupPoststate ==
                                                      States.loading
                                                  ? const Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        CircularProgressIndicator(
                                                          backgroundColor:
                                                              AppColors
                                                                  .WHITE_COLOR,
                                                          color: AppColors
                                                              .RED_COLOR,
                                                        ),
                                                      ],
                                                    )
                                                  : CustomAppExitDialog(
                                                      text2: AppStrings.DELETE,
                                                      message: AppStrings
                                                          .ARE_YOUR_SURE_DELETE_VIDEO,
                                                      ontap: () {
                                                        val.deleteGroupPost({
                                                          "group_id":
                                                              _myGroupModelData!
                                                                  .Id,
                                                          "property_id": val
                                                              .groupPostListModelData!
                                                              .data![index]!
                                                              .Id
                                                        });
                                                        // Get.back();
                                                        // Toast_Message(
                                                        //     toastmsg:
                                                        //         "Video Deleted Successfully");
                                                      });
                                            });
                                          });
                                    },
                                  ));
                            },
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 20);
                        },
                        itemCount:
                            val.groupPostListModelData?.data?.length ?? 0);
                  }),
                ),
              ),
            ],
          );
        }),
      ),

      // bottomNavigationBar: ,
    );
  }

  // Widget popupMenuWidget(index) {
  //   return PopupMenuButton<String>(
  //     padding: const EdgeInsets.only(right: 0),
  //     icon: const Icon(Icons.more_vert, color: AppColors.BLACK_COLOR),
  //     onSelected: (String value) {
  //       if (value == "Edit") {
  //         HomeController.i.tabController.index = 1;
  //         HomeController.i.index.value = index;
  //         HomeController.i.edit = true;

  //         print("index is ${index} , bool is ${HomeController.i.edit}");
  //       } else {
  //         HomeController.i.deletePost(
  //             id: HomeController.i.myPostList[index]!.id.toString(),
  //             Listindex: index);
  //       }
  //     },
  //     itemBuilder: (BuildContext context) {
  //       return options.map<PopupMenuItem<String>>((String value) {
  //         return PopupMenuItem(
  //           height: 20,
  //           value: value,
  //           child: Text(value, style: TextStyle(fontSize: 12.sp)),
  //         );
  //       }).toList();
  //     },
  //   );
  // }
}

///--------------
///

class SpecificGroupScreenClient extends StatefulWidget {
  JoinedGroupsListModelData? joinedGroupsListModelData;
  SpecificGroupScreenClient({Key? key, this.joinedGroupsListModelData})
      : super(key: key);

  @override
  State<SpecificGroupScreenClient> createState() =>
      _SpecificGroupScreenClientState();
}

class _SpecificGroupScreenClientState extends State<SpecificGroupScreenClient> {
  final List<String> menuItems = [
    AppStrings.LEAVE_GROUP,
    // AppStrings.EDIT_GROUP,
    // AppStrings.DELETE_GROUP,
  ];
  JoinedGroupsListModelData? joinedGroupsListModelData;
  @override
  void initState() {
    // TODO: implement initState
    // print(Get.arguments);
    if (Get.arguments != null) {
      joinedGroupsListModelData = Get.arguments;
    }
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context
          .read<CoreProvider>()
          .groupPostsList({"group_id": joinedGroupsListModelData!.Id});
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: AppColors.HOME_BACKGROUND_COLOR,

      body: SafeArea(
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: screeen_padding.screenPadding, vertical: 10.h),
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
                    SizedBox(
                      width: 10.w,
                    ),
                    ProfilePictureWidget(
                        size: 40,
                        // upload_icon: false,
                        is_pickImage: false,
                        // setFile: _setFile,
                        // profileImage: _profileImage,
                        profileImageUrl:
                            joinedGroupsListModelData?.groupImage ?? '',
                        assetPath: AssetPaths.PROEPRTY_IMAGE,
                        borderWidth: 1),
                    SizedBox(width: 10.w),
                    CustomText(
                      text: joinedGroupsListModelData?.categoryId?.name ?? '',
                    ),
                    const Spacer(),
                    // PopupMenuButton<String>(
                    //   shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(10.sp)),
                    //   itemBuilder: (BuildContext context) {
                    //     return menuItems.map((String item) {
                    //       return PopupMenuItem<String>(
                    //         value: item,
                    //         child: Column(
                    //           children: [
                    //             CustomText(
                    //               text: item,
                    //             ),
                    //             // Divider()
                    //           ],
                    //         ),
                    //       );
                    //     }).toList();
                    //   },
                    //   onSelected: (String selectedItem) {
                    //     // if (selectedItem == AppStrings.LEAVE_GROUP) {
                    //     //   Get.back();
                    //     // }

                    //     showDialog(
                    //         barrierDismissible: false,
                    //         context: context,
                    //         builder: (context) {
                    //           return Consumer<CoreProvider>(
                    //               builder: (context, val, _) {
                    //             if (val.leaveGroupState == States.success) {
                    //               val.initState();
                    //               Future.delayed(
                    //                       const Duration(milliseconds: 50))
                    //                   .then((value) {
                    //                 val.myGroupsModelData?.data
                    //                     ?.remove(joinedGroupsListModelData);
                    //                 Get.back();
                    //                 Get.back();
                    //               });
                    //             }
                    //             return val.leaveGroupState == States.loading
                    //                 ? const CircularProgressIndicator(
                    //                     backgroundColor: AppColors.WHITE_COLOR,
                    //                     color: AppColors.RED_COLOR,
                    //                   )
                    //                 : CustomTwoOpetionBottomSheet(
                    //                     // is_share: true,
                    //                     text1: "Leave Group",
                    //                     path1: AssetPaths.GROUP_ICON,
                    //                     ontap1: () {
                    //                       val.leaveGroup({
                    //                         "group_id":
                    //                             joinedGroupsListModelData!.Id
                    //                       });

                    //                       // Get.back();
                    //                       // Get.snackbar("Alert",
                    //                       //     "GHANTA Successfully");
                    //                       // Get.toNamed(Paths.CREATE_GROUP_SCREEN_ROUTE,
                    //                       //     arguments: AppStrings.EDIT_GROUP);
                    //                     },
                    //                     // text2: AppStrings.DELETE_GROUP,
                    //                     // path2: AssetPaths.DELETE_ICON,
                    //                     // ontap2: () {
                    //                     //   Get.back();
                    //                     //   showDialog(
                    //                     //       barrierDismissible: false,
                    //                     //       context: context,
                    //                     //       builder: (context) {
                    //                     //         return CustomAppExitDialog(
                    //                     //             text2: AppStrings.DELETE,
                    //                     //             message:
                    //                     //                 AppStrings.ARE_YOUR_SURE_DELETE_GROUP,
                    //                     //             ontap: () {
                    //                     //               Get.back();
                    //                     //               Toast_Message(
                    //                     //                   toastmsg:
                    //                     //                       "Group Deleted Successfully");
                    //                     //             });
                    //                     //       });
                    //                     // },
                    //                   );
                    //           });
                    //         });

                    //     // Handle the selected item here
                    //     print('Selected: $selectedItem');
                    //   },
                    // ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: screeen_padding.screenPadding),
                  child: Consumer<CoreProvider>(builder: (context, val, _) {
                    return ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return PostDisplayCard(
                            index: index,
                            groupPostsModelData:
                                val.groupPostListModelData!.data![index],
                            // showUserInfo: (index % 2 == 0),
                            hasMenuButton: true,
                            ontapMore: () {
                              print("object");

                              Utils.showCustomBottomSheet(
                                  context: context,
                                  bottomSheet: CustomTwoOpetionBottomSheet(
                                    // is_share: true,
                                    text1: AppStrings.DELETE_VIDEO,
                                    path1: AssetPaths.DELETE_ICON,
                                    ontap1: () {
                                      Get.back();

                                      showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (context) {
                                            return Consumer<CoreProvider>(
                                                builder: (context, val, _) {
                                              if (val.deleteGroupPoststate ==
                                                  States.success) {
                                                Future.delayed(const Duration(
                                                        milliseconds: 50))
                                                    .then(
                                                        (value) => Get.back());
                                                val.initState();
                                                val.groupPostListModelData?.data
                                                    ?.remove(val
                                                        .groupPostListModelData!
                                                        .data![index]!);
                                              }
                                              return val.deleteGroupPoststate ==
                                                      States.loading
                                                  ? const Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        CircularProgressIndicator(
                                                          backgroundColor:
                                                              AppColors
                                                                  .WHITE_COLOR,
                                                          color: AppColors
                                                              .RED_COLOR,
                                                        ),
                                                      ],
                                                    )
                                                  : CustomAppExitDialog(
                                                      text2: AppStrings.DELETE,
                                                      message: AppStrings
                                                          .ARE_YOUR_SURE_DELETE_VIDEO,
                                                      ontap: () {
                                                        val.deleteGroupPost({
                                                          "group_id":
                                                              joinedGroupsListModelData!
                                                                  .Id,
                                                          "property_id": val
                                                              .groupPostListModelData!
                                                              .data![index]!
                                                              .Id
                                                        });
                                                        // Get.back();
                                                        // Toast_Message(
                                                        //     toastmsg:
                                                        //         "Video Deleted Successfully");
                                                      });
                                            });
                                          });
                                    },
                                  ));
                            },
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 20);
                        },
                        itemCount:
                            val.groupPostListModelData?.data?.length ?? 0);
                  }),
                ),
              ),
            ],
          );
        }),
      ),

      // bottomNavigationBar: ,
    );
  }

// Widget popupMenuWidget(index) {
//   return PopupMenuButton<String>(
//     padding: const EdgeInsets.only(right: 0),
//     icon: const Icon(Icons.more_vert, color: AppColors.BLACK_COLOR),
//     onSelected: (String value) {
//       if (value == "Edit") {
//         HomeController.i.tabController.index = 1;
//         HomeController.i.index.value = index;
//         HomeController.i.edit = true;

//         print("index is ${index} , bool is ${HomeController.i.edit}");
//       } else {
//         HomeController.i.deletePost(
//             id: HomeController.i.myPostList[index]!.id.toString(),
//             Listindex: index);
//       }
//     },
//     itemBuilder: (BuildContext context) {
//       return options.map<PopupMenuItem<String>>((String value) {
//         return PopupMenuItem(
//           height: 20,
//           value: value,
//           child: Text(value, style: TextStyle(fontSize: 12.sp)),
//         );
//       }).toList();
//     },
//   );
// }
}
