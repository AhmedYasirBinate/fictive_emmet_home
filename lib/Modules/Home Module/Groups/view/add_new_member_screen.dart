import 'package:emmet/Modules/Home%20Module/Groups/models/add_member_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_clients_model.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_fields/custom_text_search_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/Widgets/user_avatar/custom_avatar.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../data/core_module/provider/core_provider.dart';
import '../../Home/model/property_list_model.dart';
import '../models/my_group_model.dart';

///Add New Members
class AddNewMembersScreen extends StatefulWidget {
  String? title, buttontext, groupId;
  AddNewMembersScreen({this.buttontext, this.title, super.key, this.groupId});

  @override
  State<AddNewMembersScreen> createState() => _AddNewMembersScreenState();
}

class _AddNewMembersScreenState extends State<AddNewMembersScreen> {
  List<String>? selectedMembers = [];

  // Function()? addNewMember;
  MyGroupModelData? _myGroupModelData;
  @override
  void initState() {
    // TODO: implement initState
    if (Get.arguments != null) {
      _myGroupModelData = Get.arguments;
      print(_myGroupModelData!.categoryId!.name);
    }

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context
          .read<CoreProvider>()
          .noGroupMembersList({"group_id": widget.groupId});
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
      title: widget.title ?? AppStrings.ADD_MEMBER,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Column(
          children: [
            // CustomTextSearchField(hinttext: AppStrings.SEARCH_MEMBER),
            SizedBox(
              height: 10.h,
            ),
            Consumer<CoreProvider>(builder: (context, val, _) {
              return Expanded(
                child: ListView.separated(
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          UserAvatar(
                              hasActiveIcon: true,
                              radius: 10,
                              userImage: val.noGroupMembersListData
                                      ?.data?[index]?.userImage ??
                                  ""),
                          10.horizontalSpace,
                          Expanded(
                            child: CustomText(
                              text:
                                  "${val.noGroupMembersListData?.data?[index]?.firstName} ${val.noGroupMembersListData?.data?[index]?.lastName}",
                            ),
                          ),

                          // /Custom Radio Button Widget
                          GestureDetector(
                            onTap: () {
                              if (selectedMembers!.contains(val
                                  .noGroupMembersListData!.data![index]!.Id)) {
                                selectedMembers!.remove(val
                                    .noGroupMembersListData!.data![index]!.Id);
                                print(selectedMembers);
                              } else {
                                selectedMembers!.add(val
                                    .noGroupMembersListData!.data![index]!.Id
                                    .toString());
                                print(selectedMembers);
                              }
                              setState(() {});
                            },
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                  border:
                                      Border.all(color: AppColors.BLACK_COLOR),
                                  shape: BoxShape.circle),
                              child: selectedMembers!.contains(val
                                      .noGroupMembersListData!.data![index]!.Id)
                                  ? Container(
                                      height: 15,
                                      width: 15,
                                      decoration: const BoxDecoration(
                                          color: AppColors.BLACK_COLOR,
                                          shape: BoxShape.circle),
                                    )
                                  : const SizedBox(
                                      height: 15,
                                      width: 15,
                                    ),
                            ),
                          ),
                        ],
                      );

                      // AddUserCard(
                      //   index: index,
                      //   clientsModelData: val.myClientsData?.data?[index] ??
                      //       MyClientsModelData(),
                      // );
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        height: 15,
                      );
                    },
                    itemCount: val.noGroupMembersListData?.data?.length ?? 0),
              );
            }),
            SizedBox(height: 10.h),
            Consumer<CoreProvider>(builder: (context, val, _) {
              if (val.addMemberState == States.success) {
                Future.delayed(const Duration(milliseconds: 50)).then((value) {
                  Get.back();
                  val.initState();
                });
              }
              return val.addMemberState == States.loading
                  ? const CircularProgressIndicator(
                      backgroundColor: AppColors.WHITE_COLOR,
                      color: AppColors.RED_COLOR,
                    )
                  : CustomButton(
                      // text: buttontext ?? AppStrings.ADD,
                      text: AppStrings.ADD,
                      onclick: () {
                        // print(val.creategroupdetailsmodel!.data!.Id);

                        print(widget.groupId);
                        if (selectedMembers!.isNotEmpty) {
                          val.addMember(AddMembermodel(
                              groupId: widget.groupId ??
                                  val.creategroupdetailsmodel!.data!.Id,
                              userIds: selectedMembers));
                        } else {
                          Utils.showToast(message: "select at least 1 member");
                        }

                        // Toast_Message(
                        //     toastmsg: buttontext == null
                        //         ? "Member Added Successfully"
                        //         : "Group Created successfully");
                        // Get.back();
                      },
                    );
            }),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}

class AddUserCard extends StatefulWidget {
  AddUserCard({Key? key, this.clientsModelData, required this.index})
      : super(key: key);
  final int index;
  MyClientsModelData? clientsModelData;

  @override
  State<AddUserCard> createState() => _AddUserCardState();
}

class _AddUserCardState extends State<AddUserCard> {
  bool isSelected = false;
  @override
  void initState() {
    super.initState();
  }
  // Use int for groupValue

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UserAvatar(
            hasActiveIcon: true,
            radius: 10,
            userImage: widget.clientsModelData?.userImage ?? ""),
        10.horizontalSpace,
        Expanded(
          child: CustomText(
            text:
                "${widget.clientsModelData!.firstName} ${widget.clientsModelData!.lastName}",
          ),
        ),

        ///Custom Radio Button Widget
        GestureDetector(
          onTap: () {
            setState(() {
              isSelected = !isSelected;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.BLACK_COLOR),
                shape: BoxShape.circle),
            child: isSelected
                ? Container(
                    height: 15,
                    width: 15,
                    decoration: const BoxDecoration(
                        color: AppColors.BLACK_COLOR, shape: BoxShape.circle),
                  )
                : const SizedBox(
                    height: 15,
                    width: 15,
                  ),
          ),
        ),
      ],
    );
  }
}
