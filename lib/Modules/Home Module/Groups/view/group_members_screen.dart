// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:emmet/Modules/Home%20Module/Groups/models/group_members_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/widget/group_list_card.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_app_existing_dialog.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../utils/app_color.dart';
import '../../../data/core_module/provider/core_provider.dart';
import '../../Home/model/category_list_model.dart';
import '../models/my_group_model.dart';
import 'add_new_member_screen.dart';

// import '../widgets/group_list_card.dart';

///Group Members Screen
class GroupMembersScreen extends StatefulWidget {
  const GroupMembersScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<GroupMembersScreen> createState() => _GroupMembersScreenState();
}

class _GroupMembersScreenState extends State<GroupMembersScreen> {
  // final clients = [
  MyGroupModelData? _myGroupModelData;
  @override
  void initState() {
    // TODO: implement initState
    _myGroupModelData = Get.arguments;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context
          .read<CoreProvider>()
          .getMembersList({"group_id": _myGroupModelData?.Id});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppStrings.GROUP_MEMBER,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Column(
          children: [
            Expanded(
              child: Consumer<CoreProvider>(builder: (context, val, _) {
                return val.membersListState == States.loading
                    ? const Center(
                        child: CircularProgressIndicator(
                          backgroundColor: AppColors.WHITE_COLOR,
                          color: AppColors.RED_COLOR,
                        ),
                      )
                    : val.membersListModelData!.data!.isNotEmpty
                        ? ListView.separated(
                            itemBuilder: (context, index) {
                              return
                                  // index == AppStrings.clientnameList.length
                                  //     ? const SizedBox(
                                  //         height: 70,
                                  //       )
                                  //     :

                                  GroupCard(
                                isRemove: true,
                                isCLient: true,
                                imagePath: val.membersListModelData
                                    ?.data?[index]?.userImage,
                                name:
                                    "${val.membersListModelData?.data?[index]?.firstName} ${val.membersListModelData?.data?[index]?.lastName}",
                                onShareNowTap: () {
                                  showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (context) {
                                        return Consumer<CoreProvider>(
                                            builder: (context, val, _) {
                                          if (val.removeMemberState ==
                                              States.success) {
                                            Future.delayed(const Duration(
                                                    milliseconds: 50))
                                                .then((value) {
                                              Get.back();
                                              setState(() {});
                                              val.membersListModelData?.data
                                                  ?.remove(val
                                                      .membersListModelData
                                                      ?.data?[index]);
                                            });
                                          }
                                          return val.removeMemberState ==
                                                  States.loading
                                              ? const Center(
                                                  child: Row(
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
                                                        color:
                                                            AppColors.RED_COLOR,
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : CustomAppExitDialog(
                                                  text2: AppStrings.REMOVE,
                                                  message: AppStrings
                                                      .ARE_YOUR_SURE_REMOVE_MEMBER,
                                                  ontap: () {
                                                    val.removeMember({
                                                      "user_id": val
                                                          .membersListModelData
                                                          ?.data?[index]
                                                          ?.Id,
                                                      "group_id":
                                                          _myGroupModelData?.Id
                                                    });
                                                  });
                                        });
                                      });
                                },
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(
                                height: 15,
                              );
                            },
                            itemCount: val.membersListModelData!.data!.length)
                        : const SizedBox();
              }),
            ),
            CustomButton(
              text: AppStrings.ADD_NEW_MEMBER,
              onclick: () {
                Get.off(
                  AddNewMembersScreen(
                    buttontext: AppStrings.CREATE_GROUP,
                    title: AppStrings.ADD_CLIENT,
                    groupId: _myGroupModelData?.Id,
                  ),
                  // arguments: val.creategroupdetailsmodel?.data
                );
                // Get.offNamed(Paths.ADD_NEW_MEMBER_SCREEN_ROUTE,
                //     arguments: _myGroupModelData?.Id);
              },
            ),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    );
  }
}
