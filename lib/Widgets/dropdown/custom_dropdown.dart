// import 'dart:convert';

// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:emmet/Widgets/text_widgets/text_widget.dart';
// import 'package:emmet/utils/app_color.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomDropDown2 extends StatefulWidget {
//   final String? dropdownValue, hintText;
//   final List<String>? dropDownData;
//   final Function(String)? onChanged;
//   final Color? color, dropdownListColor;
//   Color? fillColor;
//   String? Function(String?)? validator;
//   final double? width,
//       fontSize,
//       dropDownWidth,
//       menuItemPadding,
//       horizontalPadding,
//       verticalPadding;
//   final Color? borderColor, hintTextColor;
//   final Offset? offset;
//   CustomDropDown2(
//       {Key? key,
//       this.dropDownData,
//       this.dropdownValue,
//       this.width,
//       this.onChanged,
//       this.validator,
//       this.fontSize = 15.5,
//       this.fillColor,
//       this.dropdownListColor,
//       this.hintText,
//       this.hintTextColor,
//       this.verticalPadding,
//       this.horizontalPadding,
//       this.menuItemPadding,
//       this.dropDownWidth,
//       this.offset,
//       this.borderColor,
//       this.color})
//       : super(key: key);

//   @override
//   State<CustomDropDown2> createState() => _CustomDropDown2State();
// }

// class _CustomDropDown2State extends State<CustomDropDown2> {
//   @override
//   Widget build(BuildContext context) {
//     return dropDownTextField();
//   }

//   Widget dropDownTextField() {
//     return DropdownButtonHideUnderline(
//       child: DropdownButtonFormField2(
//         style: TextStyle(
//             color: widget.color ?? AppColors.BLACK_COLOR,
//             fontSize: widget.fontSize!.sp),
//         hint: Text(
//           widget.hintText!,
//           style: TextStyle(
//             fontSize: 14.sp,
//             color: widget.hintTextColor ?? AppColors.GREY_COLOR,
//           ),
//         ),
//         validator: widget.validator,
//         autovalidateMode: AutovalidateMode.onUserInteraction,
//         decoration: InputDecoration(
//           contentPadding: const EdgeInsets.all(15),
//           isCollapsed: true,
//           filled: true,
//           fillColor: widget.fillColor ?? AppColors.BLACK_COLOR,
//           enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50.sp),
//               borderSide: const BorderSide(color: AppColors.GREY_COLOR)),
//           focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50.sp),
//               borderSide: const BorderSide(color: AppColors.GREY_COLOR)),
//           focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50.sp),
//               borderSide: const BorderSide(color: AppColors.RED_COLOR)),
//           errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50.sp),
//               borderSide: const BorderSide(color: AppColors.RED_COLOR)),
//         ),
//         menuItemStyleData: MenuItemStyleData(
//           padding:
//               EdgeInsets.symmetric(horizontal: widget.menuItemPadding ?? 10.w),
//         ),
//         iconStyleData: const IconStyleData(
//           icon: Icon(
//             Icons.arrow_drop_down_rounded,
//             color: AppColors.RED_COLOR,
//             size: 30,
//           ),
//           // iconSize: 30,
//         ),
//         isExpanded: true,
//         items:
//             widget.dropDownData!.map<DropdownMenuItem<String>>((String value) {
//           return DropdownMenuItem<String>(
//             value: jsonEncode(value),
//             child: _text(
//                 text: value, color: widget.color ?? AppColors.WHITE_COLOR),
//           );
//         }).toList(),
//         value: widget.dropdownValue,
//         onChanged: (dynamic newValue) {
//           widget.onChanged!(newValue!);
//         },
//         selectedItemBuilder: (BuildContext context) {
//           return widget.dropDownData!.map<Widget>((dynamic item) {
//             return CustomText(
//                 text: item, color: widget.color ?? AppColors.GREY_COLOR);
//           }).toList();
//         },
//         dropdownStyleData: DropdownStyleData(
//           decoration: BoxDecoration(
//               color: widget.dropdownListColor ?? AppColors.BLACK_COLOR,
//               borderRadius: const BorderRadius.only(
//                 bottomRight: Radius.circular(10),
//                 bottomLeft: Radius.circular(10),
//               )),
//           padding: EdgeInsets.only(left: widget.horizontalPadding ?? 5.w),
//           elevation: 1,
//           width: widget.dropDownWidth ?? 0.9.sw,
//           offset: widget.offset ?? const Offset(-10, -13),
//           isOverButton: false,
//         ),
//       ),
//     );
//   }

//   Widget _text({String? text, Color? color}) {
//     return CustomText(
//       text: text ?? "",
//       fontsize: widget.fontSize!.sp,
//       color: color ?? AppColors.GREY_COLOR,
//     );
//   }
// }
import 'dart:convert';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../text_widgets/text_widget.dart';

class CustomDropDown2 extends StatelessWidget {
  final String? dropdownValue, hintText;
  final Widget? prefix;
  final List<Map>? dropDownData;
  final Function(String)? onChanged;
  final double? width,
      fontSize,
      dropDownWidth,
      buttonPadding,
      menuItemPadding,
      horizontalPadding,
      verticalPadding;
  final Color? borderColor, fillColor;
  final EdgeInsets? contentPadding;
  final Offset? offset;
  final String? Function(String?)? validator;

  const CustomDropDown2(
      {Key? key,
      this.dropDownData,
      this.borderColor = AppColors.TRANSPARENT_COLOR,
      this.dropdownValue,
      this.width,
      this.onChanged,
      this.fontSize = 15.5,
      this.hintText,
      this.verticalPadding,
      this.fillColor,
      this.horizontalPadding,
      this.validator,
      this.prefix,
      this.contentPadding,
      this.menuItemPadding,
      this.dropDownWidth,
      this.buttonPadding,
      this.offset})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
        child: DropdownButtonFormField2(
      style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppColors.BLACK_COLOR,
          fontSize: fontSize?.sp ?? 10),
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(15),
        isCollapsed: true,
        filled: true,
        fillColor: fillColor ?? AppColors.HOME_BACKGROUND_COLOR,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: const BorderSide(color: AppColors.GREY_COLOR)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: const BorderSide(color: AppColors.GREY_COLOR)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: const BorderSide(color: AppColors.RED_COLOR)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.sp),
            borderSide: const BorderSide(color: AppColors.RED_COLOR)),
      ),
      iconStyleData: IconStyleData(
        icon: const Icon(
          Icons.arrow_drop_down,
          color: AppColors.RED_COLOR, // <-- SEE HERE
        ),
        iconSize: 30.sp,
        // iconSize: 30,
      ),
      menuItemStyleData: MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: menuItemPadding ?? 0.w),
      ),
      isExpanded: true,
      items: dropDownData!.map<DropdownMenuItem<String>>((Map value) {
        return DropdownMenuItem<String>(
          value: jsonEncode(value),
          child: _text(text: value['name'], color: AppColors.BLACK_COLOR),
        );
      }).toList(),
      hint: _text(text: hintText),
      value: dropdownValue,
      onChanged: (dynamic newValue) {
        print(newValue);

        onChanged!(newValue!);
      },
      //-----------icon ki padding set hogi---------------///
      buttonStyleData: ButtonStyleData(
        padding: EdgeInsets.only(top: 0, left: buttonPadding ?? 7.w),
        //width: 0.5.sw,
      ),
      dropdownStyleData: const DropdownStyleData(
        padding: EdgeInsets.only(top: 0, left: 10),
        decoration: BoxDecoration(
            color: AppColors.HOME_BACKGROUND_COLOR,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            )),
      ),
      //           padding: EdgeInsets.only(left: widget.horizontalPadding ?? 5.w),
//           elevation: 1,
//           width: widget.dropDownWidth ?? 0.9.sw,
//           offset: widget.offset ?? const Offset(-10, -13),
//           isOverButton: false,
    ));
  }

  // TextStyle _errorStyle() {
  //   return TextStyle(
  //     color: Colors.red,
  //     height: 0.7,
  //     fontSize: 11.sp,
  //   );
  // }

  // OutlineInputBorder _outlineInputBorder() {
  //   return OutlineInputBorder(
  //     borderRadius: BorderRadius.circular(8),
  //     borderSide: BorderSide(
  //       width: 0,
  //       style: BorderStyle.none,
  //     ),
  //   );
  // }

  Widget _text({String? text, Color? color}) {
    return CustomText(
      text: text ?? "",
      fontsize: fontSize!.sp,
      color: color ?? AppColors.BLACK_COLOR,
    );
  }
}
