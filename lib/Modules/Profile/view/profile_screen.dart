// ignore_for_file: must_be_immutable

import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Modules/Profile/widget/profile_picture_widget.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  AuthProvider? _authProvider;

  @override
  Widget build(BuildContext context) {
    _authProvider = context.read<AuthProvider>();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: screeen_padding.screenPadding,
      ),
      child: SingleChildScrollView(
        child: Builder(
          builder: (context) {
            return Consumer<AuthProvider>(
              builder: (context, val, _) {
                return Column(
                  children: [
                    ProfilePictureWidget(
                      size: .13.sh,
                      // upload_icon: false,
                      is_pickImage: false,
                      // setFile: _setFile,
                      profileImageUrl: _authProvider?.userdata?.data?.userImage,
                      assetPath: AssetPaths.USER_IMAGE,
                      borderWidth: 2,
                    ),
                    20.verticalSpace,
                    CustomContainerWidget(
                      shadowColor: Colors.blue.withValues(alpha: 0.1),
                      child: Column(
                        children: [
                          _buildTextRow(
                            firstText: AppStrings.FULL_NAME,
                            secondText:
                                "${_authProvider?.userdata?.data?.firstName} ${_authProvider?.userdata?.data?.lastName}",
                          ),
                          const Divider(),
                          _authProvider!.userdata!.data!.email != null
                              ? _buildTextRow(
                                firstText: AppStrings.EMAIL_ADDRESS,
                                secondText:
                                    _authProvider?.userdata?.data?.email ?? "",
                              )
                              : const SizedBox(),
                          _authProvider!.userdata!.data!.email != null
                              ? const Divider()
                              : const SizedBox(),
                          _authProvider!.userdata!.data!.userSocialType ==
                                  "phone"
                              ? const SizedBox()
                              : _buildTextRow(
                                firstText: AppStrings.PHONE_NUMBER,
                                secondText:
                                    _authProvider
                                        ?.userdata
                                        ?.data
                                        ?.phoneNumber ??
                                    "",
                              ),
                          const Divider(),
                          AppConstant.is_agent
                              ? _buildTextRow(
                                firstText: "Referral Code",
                                secondText:
                                    _authProvider
                                        ?.userdata
                                        ?.data
                                        ?.referralCode ??
                                    "",
                              )
                              : const SizedBox.shrink(),
                          AppConstant.is_agent
                              ? const Divider()
                              : const SizedBox(),
                          AppConstant.is_agent
                              ? const SizedBox.shrink()
                              : Column(
                                children: [
                                  _buildTextRow(
                                    firstText: AppStrings.REGION,
                                    secondText:
                                        _authProvider?.userdata?.data?.region ??
                                        "",
                                  ),
                                  const Divider(),
                                ],
                              ),
                          AppConstant.is_agent
                              ? Column(
                                children: [
                                  _buildTextRow(
                                    firstText: "Company",
                                    secondText:
                                        _authProvider
                                            ?.userdata
                                            ?.data
                                            ?.company ??
                                        "",
                                  ),
                                  const Divider(),
                                  _buildTextRow(
                                    firstText: "Title",
                                    secondText:
                                        _authProvider?.userdata?.data?.title ??
                                        "",
                                  ),
                                  const Divider(),
                                ],
                              )
                              : const SizedBox.shrink(),
                          _buildTextRow(
                            firstText: AppStrings.BIO,
                            secondText:
                                _authProvider?.userdata?.data?.bio ?? "",
                          ),
                        ],
                      ),
                    ),
                    AppConstant.is_agent
                        ? Column(
                          children: [
                            50.verticalSpace,
                            CustomButton(
                              onclick: () {
                                Get.toNamed(Paths.MY_CLIENTS_SCREEN_ROUTE);
                              },
                              // width: .8.sw,
                              text: AppStrings.MY_CLIENTS,
                              textcolor: AppColors.WHITE_COLOR,
                              color: AppColors.BLACK_COLOR,
                            ),
                            10.verticalSpace,
                            CustomButton(
                              onclick: () {
                                Share.share(
                                  _authProvider?.userdata?.data?.referralCode ??
                                      "",
                                );
                              },
                              // width: .8.sw,
                              text: AppStrings.INVITE_CLIENTS,
                              textcolor: AppColors.WHITE_COLOR,
                              color: AppColors.BLACK_COLOR,
                            ),
                          ],
                        )
                        : const SizedBox.shrink(),
                  ],
                );
              },
            );
          },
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
          ),
        ],
      ),
    );
  }
}

class CustomContainerWidget extends StatelessWidget {
  final Widget child;
  final double cornerRadius;
  final Color? shadowColor;
  final Color containerColor;
  final double topPadding;
  final double bottomPadding;
  final double rightPadding;
  final double leftPadding;

  const CustomContainerWidget({
    Key? key,
    required this.child,
    this.cornerRadius = 12,
    this.leftPadding = 14,
    this.rightPadding = 14,
    this.topPadding = 16,
    this.bottomPadding = 16,
    this.shadowColor,
    this.containerColor = AppColors.WHITE_COLOR,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.fromLTRB(
            leftPadding,
            topPadding,
            rightPadding,
            bottomPadding,
          ).r,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: containerColor,
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}
