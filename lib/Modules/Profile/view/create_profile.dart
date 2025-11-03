import 'dart:developer';
import 'dart:io';
import 'package:emmet/Modules/Auth/bloc/models/create_profile_model.dart';
import 'package:emmet/Modules/Auth/bloc/provider/auth_provider.dart';
import 'package:emmet/Modules/Auth/login/widgets/phone_no_textfield.dart';
import 'package:emmet/Modules/Profile/widget/profile_picture_widget.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class CreateProfile extends StatefulWidget {
  CreateProfile({super.key});
  @override
  State<CreateProfile> createState() => _CreateProfileState();
}

class _CreateProfileState extends State<CreateProfile> {
  TextEditingController first_name = TextEditingController();
  TextEditingController last_name = TextEditingController();
  TextEditingController phone_number = TextEditingController();
  TextEditingController referral = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController bio = TextEditingController();
  TextEditingController region = TextEditingController();
  TextEditingController company = TextEditingController();
  TextEditingController title = TextEditingController();
  File? _profileImage;
  final GlobalKey<FormState> FormKey = GlobalKey<FormState>();
  set_controllers() {
    first_name.text = _authProvider?.userdata?.data?.firstName ?? "";
    last_name.text = _authProvider?.userdata?.data?.lastName ?? "";
    phone_number.text = _authProvider?.userdata?.data?.phoneNumber ?? "";
    emailController.text = _authProvider?.userdata?.data?.email ?? "";
    bio.text = _authProvider?.userdata?.data?.bio ?? "";
    region.text = _authProvider?.userdata?.data?.region ?? "";
    title.text = _authProvider?.userdata?.data?.title ?? "";
    company.text = _authProvider?.userdata?.data?.company ?? "";
  }

  bool border_color =
      Get.arguments == AppStrings.CREATEG_PROFILE ? false : true;
  bool fill_color = Get.arguments == AppStrings.CREATEG_PROFILE ? false : true;
  AuthProvider? _authProvider;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _authProvider = context.read<AuthProvider>();
    Get.arguments == AppStrings.CREATEG_PROFILE ? null : set_controllers();
    AppConstant.is_phone == true
        ? phone_number.text = "1234567891"
        : emailController.text =
            _authProvider!.userdata!.data!.email.toString();
  }

  @override
  Widget build(BuildContext context) {
    log(AppConstant.is_phone.toString());
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: Get.arguments,
      is_registration:
          Get.arguments == AppStrings.CREATEG_PROFILE ? true : false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: screeen_padding.screenPadding,
        ),
        child: Form(
          key: FormKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: ProfilePictureWidget(
                          upload_icon:
                              Get.arguments == AppStrings.CREATEG_PROFILE
                                  ? false
                                  : true,
                          is_pickImage:
                              Get.arguments == AppStrings.CREATEG_PROFILE
                                  ? true
                                  : false,
                          setFile: _setFile,
                          profileImage: _profileImage,
                          profileImageUrl:
                              _authProvider?.userdata?.data?.userImage,
                          assetPath:
                              Get.arguments == AppStrings.CREATEG_PROFILE
                                  ? AssetPaths.USER_IMAGE
                                  : AssetPaths.USER_IMAGE,
                          borderWidth: 5,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: CustomText(
                          text:
                              Get.arguments == AppStrings.CREATEG_PROFILE
                                  ? "Upload Profile Image"
                                  : "",
                          is_alignLeft: false,
                          fontsize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: firstNameTextField()),
                          SizedBox(width: 15.w),
                          Expanded(child: lastNameTextField()),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      _authProvider!.userdata!.data!.userSocialType ==
                                  "google" ||
                              _authProvider!.userdata!.data!.userSocialType ==
                                  "apple" ||
                              _authProvider!.userdata!.data!.userSocialType ==
                                  "phone"
                          ? const SizedBox()
                          : _emailTextField(),
                      SizedBox(height: 10.h),
                      _authProvider!.userdata!.data!.userSocialType == "phone"
                          ? const SizedBox()
                          : phoneNumTextField(),
                      SizedBox(height: 10.h),
                      AppConstant.is_agent
                          ? const SizedBox.shrink()
                          : _regionTextField(),
                      SizedBox(height: 10.h),
                      AppConstant.is_agent
                          ? companyTextField()
                          : const SizedBox.shrink(),
                      SizedBox(height: 10.h),
                      AppConstant.is_agent
                          ? titleTextField()
                          : const SizedBox.shrink(),
                      SizedBox(height: 10.h),
                      bioTextField(), SizedBox(height: 10.h),
                      AppConstant.is_agent
                          ? const SizedBox.shrink()
                          : Get.arguments == AppStrings.CREATEG_PROFILE
                          ? addReferralField()
                          : const SizedBox(),
                      // bioTextField(),
                      // bioTextField(),
                      // bioTextField(),
                    ],
                  ),
                ),
              ),
              // Spacer(),
              // SizedBox(height: AppConstant.is_agent?0.15.sh: 0.07.sh),
              SizedBox(height: 10.h),
              btn_widget(context),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget btn_widget(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, val, _) {
        if (val.createProfileState == States.success ||
            val.updateProfileState == States.success) {
          Future.delayed(const Duration(milliseconds: 50)).then((value) {
            if (Get.arguments == AppStrings.CREATEG_PROFILE) {
              AppConstant.is_agent
                  ? Get.offAllNamed(Paths.SUBSCRIPTION_SCREEN_ROUTE)
                  : Get.offAllNamed(Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
              Toast_Message(toastmsg: "Profile Created Successfully.");
            } else {
              Future.delayed(
                const Duration(milliseconds: 50),
              ).then((value) => Get.back());
              Toast_Message(toastmsg: "Profile Updated Successfully.");
            }
          });

          val.initState();
        }
        return val.createProfileState == States.loading ||
                val.updateProfileState == States.loading
            ? const CircularProgressIndicator(
              backgroundColor: AppColors.WHITE_COLOR,
              color: AppColors.RED_COLOR,
            )
            : CustomButton(
              onclick: () {
                final isValid = FormKey.currentState!.validate();
                if (!isValid) {
                  return;
                } else {
                  FormKey.currentState!.save();
                  if (Get.arguments == AppStrings.CREATEG_PROFILE) {
                    val.createProfile(
                      CreateProfileModel(
                        userImage:
                            _profileImage != null ? _profileImage!.path : null,
                        id: val.userdata!.data!.Id,
                        firstName: first_name.text,
                        lastName: last_name.text,
                        title: title.text,
                        company: company.text,
                        // email: emailController.text,
                        phoneNumber: phone_number.text,
                        region: region.text,
                        invitation_code: referral.text,
                        bio: bio.text,
                      ),
                    );
                  } else {
                    val.updateProfile(
                      CreateProfileModel(
                        userImage:
                            _profileImage != null ? _profileImage!.path : null,
                        id: val.userdata!.data!.Id,
                        firstName: first_name.text,
                        lastName: last_name.text,
                        title: title.text,
                        company: company.text,
                        // email: emailController.text,
                        phoneNumber: phone_number.text,
                        region: region.text,
                        bio: bio.text,
                      ),
                    );
                  }

                  FocusScope.of(context).unfocus();
                }
              },
              text:
                  Get.arguments == AppStrings.CREATEG_PROFILE
                      ? AppStrings.CREATE
                      : AppStrings.SAVE,
            );
      },
    );
  }

  Widget _regionTextField() {
    return CustomTextField(
      label: border_color ? null : AppStrings.REGION,
      hint: border_color ? AppStrings.REGION : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      // borderColor: AppColors.TRANSPARENT_COLOR,
      // fillColor: AppColors.WHITE_COLOR,
      inputFormatters: [LengthLimitingTextInputFormatter(35)],
      controller: region,
      validator: (value) {
        return FieldValidator.validateEmpty(
          label: AppStrings.REGION,
          value: value!,
        );
      },
    );
  }

  Widget firstNameTextField() {
    return CustomTextField(
      label: border_color ? null : AppStrings.FIRST_NAME,
      hint: border_color ? AppStrings.FIRST_NAME : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(30)],
      controller: first_name,
      validator: (value) {
        return FieldValidator.validateEmpty(
          value: value!,
          label: AppStrings.FIRST_NAME,
        );
      },
    );
  }

  Widget lastNameTextField() {
    return CustomTextField(
      label: border_color ? null : AppStrings.LAST_NAME,
      hint: border_color ? AppStrings.LAST_NAME : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(30)],
      controller: last_name,
      validator: (value) {
        return FieldValidator.validateEmpty(
          value: value!,
          label: AppStrings.LAST_NAME,
        );
      },
    );
  }

  Widget companyTextField() {
    return CustomTextField(
      label: border_color ? null : "Company",
      hint: border_color ? "Company" : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(30)],
      controller: company,
      validator: (value) {
        return FieldValidator.validateEmpty(value: value!, label: "Company");
      },
    );
  }

  Widget titleTextField() {
    return CustomTextField(
      label: border_color ? null : "Title",
      hint: border_color ? "Title" : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(30)],
      controller: title,
      validator: (value) {
        return FieldValidator.validateEmpty(value: value!, label: "Title");
      },
    );
  }

  Widget bioTextField() {
    return CustomTextField(
      lines: 5,
      border_radius: 10,
      label: border_color ? null : AppStrings.BIO,
      hint: border_color ? AppStrings.BIO : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(275)],
      controller: bio,
      validator: (value) {
        return FieldValidator.validateEmpty(
          value: value!,
          label: AppStrings.BIO,
        );
      },
    );
  }

  Widget addReferralField() {
    return CustomTextField(
      lines: 1,
      border_radius: 10,
      label: "Referral",
      hint: border_color ? "Referral" : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      inputFormatters: [LengthLimitingTextInputFormatter(275)],
      controller: referral,
      keyboardType: TextInputType.text,
    );
  }

  Widget phoneNumTextField() {
    return PhoneNumberTextField(
      backgroundColor: fill_color ? AppColors.WHITE_COLOR : null,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      is_clickable: !AppConstant.is_phone,
      isReadOnly: AppConstant.is_phone,
      label: border_color ? null : AppStrings.PHONE_NUMBER,
      hintText: border_color ? AppStrings.PHONE_NUMBER : null,
      controller: phone_number,
    );
  }

  Widget _emailTextField() {
    return CustomTextField(
      readOnly: !AppConstant.is_phone,
      borderColor: border_color ? AppColors.TRANSPARENT_COLOR : null,
      fillColor: fill_color ? AppColors.WHITE_COLOR : null,
      label: border_color ? null : AppStrings.EMAIL_FIELD,
      hint: border_color ? AppStrings.EMAIL_FIELD : null,
      prefxicon: fill_color ? null : AssetPaths.EMAIL_ICON,
      keyboardType: TextInputType.emailAddress,
      inputFormatters: [LengthLimitingTextInputFormatter(35)],
      controller: emailController,
      validator: (value) {
        return FieldValidator.validateEmail(value!);
      },
    );
  }

  _setFile(File? file) {
    setState(() {
      _profileImage = file;
    });
  }
}
