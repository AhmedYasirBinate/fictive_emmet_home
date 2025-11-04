// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:io';
import 'package:emmet/Modules/Home%20Module/Groups/models/create_group_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_group_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/add_new_member_screen.dart';
import 'package:emmet/Modules/Profile/widget/profile_picture_widget.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/dropdown/custom_dropdown.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/utils.dart';
import 'package:emmet/utils/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:map_location_picker/map_location_picker.dart';
// import 'package:google_maps_webservice/places.dart';
import 'package:provider/provider.dart';
import '../../../data/core_module/provider/core_provider.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});
  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  TextEditingController location = TextEditingController();
  TextEditingController state = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController region = TextEditingController();
  File? _profileImage;
  String? selectedCategoryId;
  String? selectedCategoryValue;
  final GlobalKey<FormState> FormKey = GlobalKey<FormState>();
  MyGroupModelData? _myGroupModelData;
  set_controllers() {
    if (_myGroupModelData != null) {
      location.text = _myGroupModelData?.address ?? "";
      state.text = _myGroupModelData?.state ?? "";
      city.text = _myGroupModelData?.city ?? "";
      region.text = _myGroupModelData?.region ?? "";
      type_of_category_value = null;
      debugPrint(type_of_category_value);
    }
  }

  @override
  void initState() {
    super.initState();
    if (Get.arguments[1] != null) {
      _myGroupModelData = Get.arguments[1];
    }

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
    //   await context.read<CoreProvider>().getCategoryList(CategoryModel());
    // });
    Get.arguments[0] == AppStrings.CREATE_GROUP ? null : set_controllers();
  }

  String? type_of_category_value;
  var type_of_category_list = [
    AppStrings.BUNGALOWS,
    AppStrings.APARTMENTS,
    AppStrings.VILLA,
  ];

  @override
  Widget build(BuildContext context) {
    // log(AppConstant.is_phone.toString());
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: Get.arguments[0] ?? "",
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
                              Get.arguments[0] == AppStrings.CREATE_GROUP
                                  ? false
                                  : true,
                          is_pickImage:
                              Get.arguments[0] == AppStrings.CREATE_GROUP
                                  ? true
                                  : false,
                          setFile: _setFile,
                          profileImage: _profileImage,
                          profileImageUrl: _myGroupModelData?.groupImage,
                          assetPath:
                              Get.arguments[0] == AppStrings.CREATE_GROUP
                                  ? AssetPaths.USER_IMAGE
                                  : AssetPaths.USER_IMAGE,
                          borderWidth: 5,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: CustomText(
                          text:
                              Get.arguments[0] == AppStrings.CREATE_GROUP
                                  ? "Upload group Image"
                                  : "Change group Image",
                          is_alignLeft: false,
                          fontsize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Consumer<CoreProvider>(
                        builder: (context, val, _) {
                          if (val.categoryListState == States.success) {
                            val.initState();
                          }
                          return val.categoryListState == States.loading
                              ? const CircularProgressIndicator(
                                backgroundColor: AppColors.WHITE_COLOR,
                                color: AppColors.RED_COLOR,
                              )
                              : category_drop_down();
                        },
                      ),
                      SizedBox(height: 10.h),
                      locationWidget(),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          stateWidget(),
                          SizedBox(width: 10.w),
                          cityWidget(),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      // _regionTextField(),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),
              ),
              // Spacer(),
              // SizedBox(height: 0.22.sh),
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
    return Consumer<CoreProvider>(
      builder: (context, val, _) {
        if (val.createGroupState == States.success) {
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
            await context.read<CoreProvider>().myGroupList(MyGroupModel());
          });
          Future.delayed(const Duration(milliseconds: 50)).then((value) {
            Get.off(
              AddNewMembersScreen(
                buttontext: AppStrings.CREATE_GROUP,
                title: AppStrings.ADD_CLIENT,
                groupId: val.creategroupdetailsmodel?.data?.Id,
              ),
              // arguments: val.creategroupdetailsmodel?.data
            );
          });
          val.initState();
        }
        if (val.editGroupState == States.success) {
          _myGroupModelData?.address = location.text;
          _myGroupModelData?.state = state.text;
          _myGroupModelData?.city = city.text;
          _myGroupModelData?.region = region.text;

          _myGroupModelData?.categoryId?.name =
              selectedCategoryValue ?? _myGroupModelData?.categoryId?.name;

          Future.delayed(const Duration(milliseconds: 50)).then((value) {
            Get.back();
            Get.back();
          });

          val.initState();
        }
        return val.createGroupState == States.loading ||
                val.editGroupState == States.loading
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
                  // if (Get.arguments[0] == AppStrings.CREATE_GROUP) {
                  if (_myGroupModelData == null) {
                    if (_profileImage != null) {
                      val.createGroup(
                        CreateGroupModel(
                          categoryId: selectedCategoryId,
                          groupImage: _profileImage?.path,
                          address: location.text,
                          state: state.text,
                          city: city.text,
                          region: region.text,
                        ),
                      );
                    } else {
                      Utils.showToast(message: "Image required");
                    }
                    // Get.off(AddNewMembersScreen(
                    //   buttontext: AppStrings.CREATE_GROUP,
                    //   title: AppStrings.ADD_CLIENT,
                    // ));

                    // Get.offAllNamed(Paths.SUBSCRIPTION_SCREEN_ROUTE);
                    // Toast_Message(toastmsg: "Group Created Successfully.");
                  } else {
                    val.editGroup(
                      CreateGroupModel(
                        id: _myGroupModelData!.Id,
                        categoryId:
                            selectedCategoryId ??
                            _myGroupModelData?.categoryId?.Id,
                        groupImage: _profileImage?.path,
                        address: location.text,
                        state: state.text,
                        city: city.text,
                        region: region.text,
                      ),
                    );
                    // Toast_Message(toastmsg: "Group Updated Successfully.");
                  }
                  FocusScope.of(context).unfocus();
                }
              },
              text:
                  Get.arguments[0] == AppStrings.CREATE_GROUP
                      ? AppStrings.CONTINUE
                      : AppStrings.SAVE,
            );
      },
    );
  }

  Widget _regionTextField() {
    return CustomTextField(
      borderColor: AppColors.TRANSPARENT_COLOR,
      fillColor: AppColors.WHITE_COLOR,
      hint: AppStrings.REGION,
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

  Widget category_drop_down() {
    final coreProvider = context.read<CoreProvider>();

    // Handle null safely
    if (coreProvider.categorydata?.data == null ||
        coreProvider.myGroupsModelData?.data == null) {
      return const CircularProgressIndicator(
        backgroundColor: AppColors.WHITE_COLOR,
        color: AppColors.RED_COLOR,
      );
    }

    final filteredCategories =
        coreProvider.categorydata!.data!
            .where(
              (element) =>
                  !coreProvider.myGroupsModelData!.data!
                      .whereType<MyGroupModelData>() // avoid nulls
                      .map((e) => e.categoryId?.name)
                      .contains(element?.name),
            )
            .toList()
            .map((e) => {"name": e?.name ?? "", "ids": e?.Id?.toString() ?? ""})
            .toList();

    return CustomDropDown2(
      dropDownData: filteredCategories,
      hintText: _myGroupModelData?.categoryId?.name ?? AppStrings.CATEGORY,
      dropdownValue: type_of_category_value,
      fillColor: AppColors.WHITE_COLOR,
      onChanged: (value) {
        setState(() {
          type_of_category_value = value.toString();
          selectedCategoryId = jsonDecode(value)['ids'].toString();
          selectedCategoryValue = jsonDecode(value)['name'].toString();
        });
      },
      validator: (value) {
        if (_myGroupModelData == null) {
          return FieldValidator.validateNull(
            value: value ?? "",
            label: AppStrings.CATEGORY,
          );
        }
        return null;
      },
    );
  }

  Widget locationWidget() {
    return CustomTextField(
      readOnly: true,
      hint: AppStrings.LOCATION,
      borderColor: AppColors.TRANSPARENT_COLOR,
      fillColor: AppColors.WHITE_COLOR,
      sufixImage: Padding(
        padding: const EdgeInsets.only(right: 7),
        child: Image.asset(
          AssetPaths.LOCATION_ICON,
          scale: 4,
          color: AppColors.RED_COLOR,
        ),
      ),
      controller: location,
      prefixRIghtPadding: 10.w,
      validator: (value) {
        return FieldValidator.validateEmpty(
          value: value!,
          label: AppStrings.LOCATION,
        );
      },

      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => MapLocationPicker(
                  apiKey: AppConstant.googleApiKey, // from key.dart
                  popOnNextButtonTaped: true,
                  currentLatLng: const LatLng(
                    29.146727,
                    76.464895,
                  ), // optional default
                  onNext: (result) {
                    if (result != null) {
                      setState(() {
                        location.text = result.formattedAddress ?? "";
                        // You can parse components if you want city/state
                        city.text =
                            result.addressComponents
                                .firstWhere(
                                  (c) => c.types.contains("locality"),
                                  orElse:
                                      () => AddressComponent(
                                        longName: "",
                                        shortName: "",
                                        types: [],
                                      ),
                                )
                                .longName;
                        state.text =
                            result.addressComponents
                                .firstWhere(
                                  (c) => c.types.contains(
                                    "administrative_area_level_1",
                                  ),
                                  orElse:
                                      () => AddressComponent(
                                        longName: "",
                                        shortName: "",
                                        types: [],
                                      ),
                                )
                                .longName;
                      });
                    }
                  },
                  onSuggestionSelected: (PlacesDetailsResponse? details) {
                    if (details != null) {
                      setState(() {
                        location.text = details.result.formattedAddress ?? "";
                        city.text =
                            details.result.addressComponents
                                .firstWhere(
                                  (c) => c.types.contains("locality"),
                                  orElse:
                                      () => AddressComponent(
                                        longName: "",
                                        shortName: "",
                                        types: [],
                                      ),
                                )
                                .longName;
                        state.text =
                            details.result.addressComponents
                                .firstWhere(
                                  (c) => c.types.contains(
                                    "administrative_area_level_1",
                                  ),
                                  orElse:
                                      () => AddressComponent(
                                        longName: "",
                                        shortName: "",
                                        types: [],
                                      ),
                                )
                                .longName;
                      });
                    }
                  },
                ),
          ),
        );
      },

      // onTap: () async {
      //   final Prediction? prediction = await AppConstant.addressPicker(context);
      //   if (prediction != null) {
      //     Map<String, dynamic> address = await AppConstant.findStreetAreaMethod(
      //       context: context,
      //       prediction: prediction.description ?? location.text,
      //     );
      //     setState(() {
      //       city.text = address["city"] ?? "";
      //       state.text = address["state"] ?? "";
      //       // _locationCtrl.text = prediction.description ?? _locationCtrl.text;
      //       location.text = address["address"] ?? "";
      //     });
      //   }
      // },
    );
  }

  Widget stateWidget() {
    return Expanded(
      child: CustomTextField(
        readOnly: true,
        hint: AppStrings.STATE,
        borderColor: AppColors.TRANSPARENT_COLOR,
        fillColor: AppColors.WHITE_COLOR,
        controller: state,
        prefixRIghtPadding: 10.w,
        validator: (value) {
          return FieldValidator.validateEmpty(
            value: value!,
            label: AppStrings.STATE,
          );
        },
      ),
    );
  }

  Widget cityWidget() {
    return Expanded(
      child: CustomTextField(
        readOnly: true,
        hint: AppStrings.CITY,
        borderColor: AppColors.TRANSPARENT_COLOR,
        fillColor: AppColors.WHITE_COLOR,
        controller: city,
        prefixRIghtPadding: 10.w,
        validator: (value) {
          return FieldValidator.validateEmpty(
            value: value!,
            label: AppStrings.CITY,
          );
        },
      ),
    );
  }

  _setFile(File? file) {
    setState(() {
      _profileImage = file;
    });
  }
}
