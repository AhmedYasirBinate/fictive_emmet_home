import 'dart:convert';

import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/dropdown/custom_dropdown.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_bottom_sheet.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/utils.dart';
import 'package:emmet/utils/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../utils/Routes/app_routes.dart';
import '../../../data/core_module/provider/core_provider.dart';

class FilterBottomSheet extends StatefulWidget {
  Function()? ontap;

  FilterBottomSheet({Key? key, this.ontap}) : super(key: key);

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  Map<String, List<String>> usStatesAndCities = {
    'Alabama': ['Birmingham', 'Montgomery', 'Mobile', 'Huntsville'],
    'Alaska': ['Anchorage', 'Fairbanks', 'Juneau', 'Sitka'],
    'Arizona': ['Phoenix', 'Tucson', 'Mesa', 'Chandler'],
    'Arkansas': ['Little Rock', 'Fort Smith', 'Fayetteville', 'Springdale'],
    'California': ['Los Angeles', 'San Francisco', 'San Diego', 'San Jose'],
    'Colorado': ['Denver', 'Colorado Springs', 'Aurora', 'Fort Collins'],
    'Connecticut': ['Bridgeport', 'New Haven', 'Hartford', 'Stamford'],
    'Delaware': ['Wilmington', 'Dover', 'Newark', 'Middletown'],
    'Florida': ['Miami', 'Orlando', 'Tampa', 'Jacksonville'],
    // Add cities for other states as well...
  };
  bool _keyboardVisible = false;
  String? type_of_category_value;
  String? type_of_state_value;
  String? type_of_city_value,
      selectCategoryValue,
      selectStateValue,
      selectCityValue;
  var type_of_category_list = [
    AppStrings.BUNGALOWS,
    AppStrings.APARTMENTS,
    AppStrings.VILLA,
  ];
  var type_of_state_list = [
    AppStrings.BUNGALOWS,
    AppStrings.APARTMENTS,
    AppStrings.VILLA,
  ];
  List<String>? type_of_city_list = [];
  DateTime? Date;

  TextEditingController date = TextEditingController();
  TextEditingController region = TextEditingController();
  @override
  Widget build(BuildContext context) {
    _keyboardVisible = MediaQuery.of(context).viewInsets.bottom != 0;
    return CustomBottomSheet(
      // height: _keyboardVisible ? 0.85.sh : 0.5.sh,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
              is_alignLeft: false,
              text: AppStrings.SEARCH_BY_FILTER,
              fontWeight: FontWeight.bold,
              fontsize: 14.sp,
            ),
            SizedBox(height: 10.h),
            // Padding(padding: EdgeInsets.only(top: 0.03.sw)),
            category_drop_down(),
            SizedBox(height: 10.h),
            CustomTextField(
              borderColor: AppColors.TRANSPARENT_COLOR,
              onTap: () async {
                Date = await Utils.displayDatePicker(
                    context: context,
                    firstDate: DateTime(1950),
                    lastDate: DateTime.now());
                if (Date != null) {
                  date.text = Utils.formatDate(
                      pattern: AppConstant.MM_DD_YYYY_FORMAT, date: Date);
                }
              },
              controller: date,
              readOnly: true,
              fillColor: AppColors.FIELD_COLOR,
              hintColor: AppColors.BLACK_COLOR,
              hint: AppStrings.DATE,
              sufixImage: Image.asset(AssetPaths.CALENDAR_ICON, scale: 5),
              // inputFormatters: [LengthLimitingTextInputFormatter(35)],
            ),
            SizedBox(height: 10.h),
            // Padding(padding: EdgeInsets.only(top: 0.03.sw)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(child: state_drop_down()),
                SizedBox(width: 10.h),
                Expanded(child: city_drop_down()),
              ],
            ),
            SizedBox(height: 10.h),
            CustomTextField(
              borderColor: AppColors.TRANSPARENT_COLOR,
              fillColor: AppColors.FIELD_COLOR,
              hintColor: AppColors.BLACK_COLOR,
              controller: region,
              hint: AppStrings.REGION,
              inputFormatters: [LengthLimitingTextInputFormatter(35)],
            ),
            SizedBox(height: 10.h),
            CustomButton(
              onclick: () {
                if (type_of_category_value != null ||
                    date.text.isNotEmpty ||
                    type_of_state_value != null ||
                    type_of_city_value != null ||
                    region.text.isNotEmpty) {
                  print(region.text);
                  FocusManager.instance.primaryFocus?.unfocus();
                  Get.back();
                  Get.toNamed(Paths.FILTER_SEARCH_SCREEN_ROUTE, arguments: [
                    selectCategoryValue,
                    date.text,
                    selectStateValue,
                    selectCityValue,
                    region.text
                  ]);
                  FocusScope.of(context).unfocus();
                } else {
                  Utils.showToast(message: "Please select at least 1 ");
                }
              },
              text: AppStrings.SHOW_RESULT,
            )
          ],
        ),
      ),
    );
  }

  Widget category_drop_down() {
    return CustomDropDown2(
        dropDownData: context
            .read<CoreProvider>()
            .categorydata!
            .data
            ?.map((e) => {
                  "name": e!.name!,
                  "ids": e.Id.toString(),
                })
            .toList(),
        // dropDownData: type_of_category_list,
        hintText: AppStrings.CATEGORY,
        dropdownValue: type_of_category_value,
        // dropdownListColor: AppColors.FIELD_COLOR,
        // hintTextColor: AppColors.BLACK_COLOR,
        // color: AppColors.BLACK_COLOR,
        // fillColor: AppColors.FIELD_COLOR,
        onChanged: (value) {
          setState(() {
            selectCategoryValue = jsonDecode(value)['name'].toString();
            setState(() {
              type_of_category_value = value.toString();
              // selectedCategoryId = jsonDecode(value)['ids'].toString();
              // selectedCategoryValue = jsonDecode(value)['name'].toString();
            });
          });
        },
        validator: (value) {
          return FieldValidator.validateNull(value: value ?? "", label: "");
        });
  }

  Widget state_drop_down() {
    return CustomDropDown2(
        dropDownWidth: 0.4.sw,
        // dropDownData: usStatesAndCities.keys.toList(),
        dropDownData: usStatesAndCities.keys
            .map((e) => {
                  "name": e,
                  // "ids": e.Id.toString(),
                })
            .toList(),
        hintText: AppStrings.STATE,
        dropdownValue: type_of_state_value,
        // dropdownListColor: AppColors.FIELD_COLOR,
        // hintTextColor: AppColors.BLACK_COLOR,
        // color: AppColors.BLACK_COLOR,
        // fillColor: AppColors.FIELD_COLOR,
        onChanged: (value) {
          // print(value);
          // setState(() {
          type_of_state_value = value.toString();
          selectStateValue = jsonDecode(value)['name'].toString();
          // print(selectStateValue);
          type_of_city_list = usStatesAndCities[value]!;
          print(usStatesAndCities['Alabama']);
          //   selectStateValue = value.toString();
          // });
        },
        validator: (value) {
          return FieldValidator.validateNull(value: value ?? "", label: "");
        });
  }

  Widget city_drop_down() {
    return CustomDropDown2(
        dropDownWidth: 0.4.sw,
        // dropDownData: type_of_city_list,
        hintText: AppStrings.CITY,
        dropdownValue: type_of_city_value,
        dropDownData: type_of_city_list!
            .map((e) => {
                  "name": e,
                  // "ids": e.Id.toString(),
                })
            .toList(),
        // dropdownListColor: AppColors.FIELD_COLOR,
        // hintTextColor: AppColors.BLACK_COLOR,
        // color: AppColors.BLACK_COLOR,
        // fillColor: AppColors.FIELD_COLOR,
        onChanged: (value) {
          setState(() {
            type_of_city_value = value.toString();
            selectCityValue = jsonDecode(value)['name'].toString();
          });
        },
        validator: (value) {
          return FieldValidator.validateNull(value: value ?? "", label: "");
        });
  }
}
