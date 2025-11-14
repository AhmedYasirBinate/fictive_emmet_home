// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:io';
import 'package:emmet/Modules/Home%20Module/Home/view/home_screen.dart';
import 'package:emmet/Modules/Home%20Module/Settings/setting_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/group_list_screen.dart';
import 'package:emmet/Modules/Home%20Module/widget/custom_drawer.dart';
import 'package:emmet/Modules/Profile/view/profile_screen.dart';
import 'package:emmet/Widgets/app_bars/custom_app_header.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_fields/custom_text_search_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_app_existing_dialog.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomNavigationBAr extends StatefulWidget {
  int? index;
  bool? search;
  BottomNavigationBAr({Key? key, this.index = 0, this.search = true})
    : super(key: key);

  @override
  State<BottomNavigationBAr> createState() => _BottomNavigationBArState();
}

class _BottomNavigationBArState extends State<BottomNavigationBAr> {
  GlobalKey<ScaffoldState> globalkey = GlobalKey<ScaffoldState>();

  static const List title_LIST = [
    AppStrings.HOME,
    AppStrings.GROUPS,
    AppStrings.SETTING,
    AppStrings.PROFILE,
  ];
  final List<Widget> _widgetOptions = [
    const HomeScreen(),
    const GroupScreen(),
    const SettingsScreen(),
    ProfileScreen(),
  ];
  static const List client_title_LIST = [
    AppStrings.HOME,
    AppStrings.SETTING,
    AppStrings.PROFILE,
  ];
  final List<Widget> client_widgetOptions = [
    const HomeScreen(),
    const SettingsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    log(AppConstant.is_agent.toString());
    Future<bool> onWillPop() async {
      return (await showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) {
              return CustomAppExitDialog(
                message: AppStrings.DO_YOU_WANT_TO_EXIT_AN_APP,
                text2: AppStrings.EXIT,
                ontap: () {
                  exit(0);
                },
              );
            },
          )) ??
          false;
    }

    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        extendBody: false,
        // resizeToAvoidBottomInset: false,
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.HOME_BACKGROUND_COLOR,
        body: Column(
          children: [
            appBarWidget(),
            const SizedBox(height: 50),
            Expanded(
              child:
                  AppConstant.is_agent
                      ? _widgetOptions.elementAt(widget.index ?? 0)
                      : client_widgetOptions.elementAt(widget.index ?? 0),
            ),
          ],
        ),
        drawer: CustomDrawer(),
        key: globalkey,
        bottomNavigationBar: bottom_navigation_bar(),
        // floatingActionButtonLocation:
        //     FloatingActionButtonLocation.,
        floatingActionButton:
            AppConstant.is_agent
                ? widget.index == 1
                    ? floatingActionButton()
                    : const SizedBox.shrink()
                : null,
      ),
    );
  }

  Widget appBarWidget() {
    return
    // widget.index == 2
    //     ? Container()
    //     :
    CustomAppHeader(
      is_registration: false,
      title:
          AppConstant.is_agent
              ? title_LIST[widget.index!]
              : client_title_LIST[widget.index!],
      leading: AssetPaths.MENU_ICON,
      onclickLead: () {
        globalkey.currentState?.openDrawer();
        FocusManager.instance.primaryFocus?.unfocus();
      },

      // ZoomDrawer.of(context)!.toggle(),
      action:
          AppConstant.is_agent
              ? widget.index == 3
                  ? AssetPaths.EDIT_ICON
                  : AssetPaths.NOTIFICATION_ICON
              : widget.index == 2
              ? AssetPaths.EDIT_ICON
              : AssetPaths.NOTIFICATION_ICON,
      onclickAction: () {
        AppConstant.is_agent
            ? widget.index == 3
                ? Get.toNamed(
                  Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
                  arguments: AppStrings.EDIT_PROFILE,
                )
                : Get.toNamed(Paths.NOTIFICATION_SCREEN_ROUTE)
            : widget.index == 2
            ? Get.toNamed(
              Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
              arguments: AppStrings.EDIT_PROFILE,
            )
            : Get.toNamed(Paths.NOTIFICATION_SCREEN_ROUTE);
        // Get.toNamed(Paths.CREATE_GROUP_SCREEN_ROUTE,arguments: AppStrings.CREATE_GROUP);
      },
      // is_search == true
      headChild:
          widget.index == 0
              ? widget.search == true
                  ? Padding(
                    padding: EdgeInsets.only(
                      left: screeen_padding.screenPadding,
                      right: screeen_padding.screenPadding,
                      top: 0.12.sh,
                      bottom: 5.h,
                    ),
                    child: CustomTextSearchField(),

                    // : clinicNameDropdownWidget(),
                  )
                  : const SizedBox.shrink()
              : Container(),
    );
  }

  GestureDetector floatingActionButton() {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          Paths.CREATE_GROUP_SCREEN_ROUTE,
          arguments: [AppStrings.CREATE_GROUP, null],
        );
        setState(() {
          // widget.index = 0;
          // widget.search = true;
          // title = AppStrings.HOME_TEXT;
          // AppConstant.zoom_index = 0;
        });
      },
      child: Container(
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          color: AppColors.WHITE_COLOR,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.RED_COLOR, width: 2),
        ),
        child: Icon(Icons.add, color: AppColors.RED_COLOR, size: 30.sp),
      ),
    );
  }

  Widget bottom_navigation_bar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppConstant.is_agent ? 0 : 10),
      height: 0.11.sh,
      decoration: const BoxDecoration(
        color: AppColors.RED_COLOR,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          topLeft: Radius.circular(20),
        ),
      ),
      // image: DecorationImage(
      //     image: AssetImage(AssetPaths.BOTTOM_IMAGE), fit: BoxFit.fill)),
      child: userNavigationWidget(),
    );
  }

  Widget userNavigationWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child:
          !AppConstant.is_agent
              ? client_bottom_item_row()
              : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.index = 0;
                        widget.search = true;
                        // title = AppStrings.APPOINMENTS_TEXT;
                        // AppConstant.zoom_index = 1;
                      });
                    },
                    child: bottom_items(
                      0,
                      AssetPaths.HOME_ICON,
                      AppStrings.HOME,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.index = 1;
                        widget.search = false;
                        // title = AppStrings.LOCATION_TEXT;
                        // AppConstant.zoom_index = 2;
                      });
                    },
                    child: bottom_items(
                      1,
                      AssetPaths.GROUP_MENU_ICON,
                      AppStrings.GROUPS,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.index = 2;
                        widget.search = false;
                        // title = AppStrings.SETTINGS_TEXT;
                        // AppConstant.zoom_index = 3;
                      });
                    },
                    child: bottom_items(
                      2,
                      AssetPaths.SETTING_ICON,
                      AppStrings.SETTING,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.index = 3;
                        widget.search = false;
                        // title = AppStrings.PROFILE_TEXT;
                        // AppConstant.zoom_index = 4;
                      });
                    },
                    child: bottom_items(
                      3,
                      AssetPaths.USER_ICON,
                      AppStrings.PROFILE,
                    ),
                  ),
                ],
              ),
    );
  }

  Widget client_bottom_item_row() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              widget.index = 0;
              widget.search = true;
              // title = AppStrings.APPOINMENTS_TEXT;
              // AppConstant.zoom_index = 1;
            });
          },
          child: bottom_items(0, AssetPaths.HOME_ICON, AppStrings.HOME),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              widget.index = 1;
              widget.search = false;
              // title = AppStrings.SETTINGS_TEXT;
              // AppConstant.zoom_index = 3;
            });
          },
          child: bottom_items(1, AssetPaths.SETTING_ICON, AppStrings.SETTING),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              widget.index = 2;
              widget.search = false;
              // title = AppStrings.PROFILE_TEXT;
              // AppConstant.zoom_index = 4;
            });
          },
          child: bottom_items(2, AssetPaths.USER_ICON, AppStrings.PROFILE),
        ),
      ],
    );
  }

  Widget bottom_items(inIndex, icon, text) {
    return Column(
      // mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Image.asset(
          AssetPaths.NAV_ICON,
          scale: 4.sp,
          color:
              widget.index == inIndex
                  ? AppColors.WHITE_COLOR
                  : AppColors.TRANSPARENT_COLOR,
        ),
        Image.asset(
          icon,
          scale: 3.sp,
          color:
              widget.index == inIndex
                  ? AppColors.WHITE_COLOR
                  : AppColors.GREY_COLOR,
        ),
        // SizedBox(height: 5.h),
        CustomText(
          color:
              widget.index == inIndex
                  ? AppColors.WHITE_COLOR
                  : AppColors.GREY_COLOR,
          text: text,
          fontsize: 11,
        ),
      ],
    );
  }

  // Widget clinicNameDropdownWidget() {
  //   return CustomDropDown2(
  //     dropDownData: clinicNameList,
  //     hintText: AppStrings.CLINIC_NAME_TEXT,
  //     dropdownValue: _clinicNameValue,
  //     dropdownListColor: Color.fromARGB(255, 241, 241, 241),
  //     // hintText: AppStrings.GENDER_TEXT,
  //     hintTextColor: AppColors.DARK_BLUE_COLOR,
  //     color: AppColors.DARK_BLUE_COLOR,
  //     // dropdownValue: _userCategoryValue,
  //     fillColor: AppColors.WHITE_COLOR,
  //     // offset: const Offset(-16, -20),
  //     onChanged: (value) {
  //       setState(() {
  //         _clinicNameValue = value.toString();
  //       });
  //     },
  //   );
  // }
}
