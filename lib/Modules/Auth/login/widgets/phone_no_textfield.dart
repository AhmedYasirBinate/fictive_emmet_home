import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

class PhoneNumberTextField extends StatelessWidget {
  final Color? backgroundColor;
  final Color? borderColor;
  String? hintText;
  String? label;
  final ValueChanged<PhoneNumber>? onChanged;
  final bool? isBorder;
  final bool isReadOnly;
  final bool is_clickable;
  final TextEditingController? controller;
  final Future<String?> Function(PhoneNumber?)? validator;
  final FocusNode _focusNode = FocusNode();
  PhoneNumberTextField(
      {Key? key,
      this.controller,
      this.validator,
      this.backgroundColor,
      this.borderColor,
      this.isBorder,
      this.hintText,
      this.label,
      this.is_clickable = true,
      this.isReadOnly = false,
      this.onChanged})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return IntlPhoneField(
      is_clickable: is_clickable,
      showCursor: is_clickable,
      readOnly: isReadOnly,
      showDropdownIcon: false,
      invalidNumberMessage: "     Invalid Phone",
      validator: validator,
      style: const TextStyle(
        fontSize: 16,
        color: AppColors.BLACK_COLOR,
      ),
      autovalidateMode: AutovalidateMode.disabled,
      controller: controller,
      dropdownTextStyle: const TextStyle(
        fontSize: 16,
        color: AppColors.BLACK_COLOR,
      ),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        contentPadding: EdgeInsets.zero,
        filled: backgroundColor != null ? true : false,
        fillColor: backgroundColor,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: BorderSide(
                width: 1, color: borderColor ?? AppColors.BLACK_COLOR)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: BorderSide(
                width: 1, color: borderColor ?? AppColors.BLACK_COLOR)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: const BorderSide(color: AppColors.RED_COLOR)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: const BorderSide(color: AppColors.RED_COLOR)),
        hintText: AppStrings.PHONE_NUMBER,
        counter: const SizedBox.shrink(),
        border: InputBorder.none,
        hintStyle: TextStyle(color: AppColors.BLACK_COLOR, fontSize: 14.sp),
        label: Text(label ?? ""),
        labelStyle: TextStyle(color: AppColors.BLACK_COLOR, fontSize: 14.sp),
        errorMaxLines: 3,
        errorStyle: const TextStyle(
          color: Colors.red,
          height: 1,
        ),
      ),
      onChanged: onChanged,
      onCountryChanged: (country) {
        print('Country changed to: ${country.dialCode}');
      },
    );
  }
}


