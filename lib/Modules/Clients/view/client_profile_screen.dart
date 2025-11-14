// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:emmet/Modules/Clients/widget/my_client_card.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_clients_model.dart';
import 'package:emmet/Modules/Profile/view/profile_screen.dart';
import 'package:emmet/Modules/Profile/widget/profile_picture_widget.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_dialoge.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_two_option_bottomSheet.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/report_cancel_post_dialog.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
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

class ClientProfileScreen extends StatefulWidget {
  const ClientProfileScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  MyClientsModelData? _myClientsModelData;

  @override
  void initState() {
    // TODO: implement initState

    _myClientsModelData = Get.arguments[1];
    print(_myClientsModelData!.Id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppConstant.is_agent
          ? AppStrings.CLIENTS_PROFILE
          : AppStrings.AGENT_PROFILE,
      action: AssetPaths.DOTS_ICON,
      onclickAction: () {
        Utils.showCustomBottomSheet(
            context: context,
            bottomSheet: Consumer<CoreProvider>(builder: (context, val, _) {
              return CustomTwoOpetionBottomSheet(
                // is_share: true,
                text1:
                    "Report ${_myClientsModelData?.firstName ?? ""} ${_myClientsModelData?.lastName ?? ""}",
                path1: AssetPaths.REPORT_ICON,
                ontap1: () {
                  // print(_myClientsModelData!.Id);
                  // Get.back();

                  showDialog(
                      context: context,
                      builder: (context) {
                        return Consumer<CoreProvider>(
                            builder: (context, val, _) {
                          return ReportCancelPostDialog(
                            reportUserId: _myClientsModelData!.Id,
                            title:
                                "Report ${_myClientsModelData?.firstName ?? ""} ${_myClientsModelData?.lastName ?? ""}",
                            hinttext: 'Why do you want to report ?',
                          );
                        });
                      });
                },
              );
            }));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ProfilePictureWidget(
                  size: .13.sh,
                  // upload_icon: false,
                  is_pickImage: false,
                  // setFile: _setFile,
                  // profileImage: _profileImage,
                  profileImageUrl: _myClientsModelData?.userImage,
                  assetPath: AssetPaths.USER_IMAGE,
                  borderWidth: 2),
              20.verticalSpace,
              CustomContainerWidget(
                shadowColor: Colors.blue.withOpacity(0.1),
                child: Column(
                  children: [
                    _buildTextRow(
                        firstText: AppStrings.FULL_NAME,
                        secondText:
                            "${_myClientsModelData?.firstName ?? ""} ${_myClientsModelData?.lastName ?? ""}"),
                    const Divider(),
                    _buildTextRow(
                        firstText: AppStrings.EMAIL_ADDRESS,
                        secondText: _myClientsModelData?.email ?? ""),
                    const Divider(),
                    _buildTextRow(
                        firstText: AppStrings.PHONE_NUMBER,
                        secondText: _myClientsModelData?.phoneNumber ?? ""),
                    const Divider(),
                    _buildTextRow(
                        firstText: AppStrings.LOCATION,
                        secondText: _myClientsModelData?.region ?? ""),
                    const Divider(),
                    _buildTextRow(
                        firstText: AppStrings.BIO,
                        secondText: _myClientsModelData?.bio ?? ""),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextRow({
    required String firstText,
    required String secondText,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.0.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: CustomText(
              align: Alignment.centerLeft,
              text: firstText,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: CustomText(
              // textAlign: TextAlign.end,
              is_alignLeft: false,
              align: Alignment.topRight,
              text: secondText,
            ),
          )
        ],
      ),
    );
  }
}

// class CustomContainerWidget extends StatelessWidget {
//   final Widget child;
//   final double cornerRadius;
//   final Color? shadowColor;
//   final Color containerColor;
//   final double topPadding;
//   final double bottomPadding;
//   final double rightPadding;
//   final double leftPadding;

//   const CustomContainerWidget(
//       {Key? key,
//       required this.child,
//       this.cornerRadius = 12,
//       this.leftPadding = 14,
//       this.rightPadding = 14,
//       this.topPadding = 16,
//       this.bottomPadding = 16,
//       this.shadowColor,
//       this.containerColor = AppColors.WHITE_COLOR})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.fromLTRB(
//               leftPadding, topPadding, rightPadding, bottomPadding)
//           .r,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: containerColor,
//         boxShadow: [
//           BoxShadow(
//             color: shadowColor ?? Colors.grey.withOpacity(0.1),
//             spreadRadius: 2,
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }
// }
