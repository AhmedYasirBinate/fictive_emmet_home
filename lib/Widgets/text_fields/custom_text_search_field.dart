import 'package:emmet/Modules/Home%20Module/Home/widget/filter_bottom_sheet.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomTextSearchField extends StatefulWidget {
  void Function()? onPrefixTap;
  // void Function()? onTap;
  // String? prefxicon;
  TextInputType? keyboardType;
  // double? prefixRIghtPadding, sufixRIghtPadding, prefixLeftPadding;
  // IconData? sufixicon;
  Widget? sufixImage, prefixImage;
  // int? lines;
  // bool readOnly, divider, label;
  // FocusNode? myFocusNode;
  // EdgeInsetsGeometry? contentPadding;
  // final String hint;
  // final double? fontsize, width;
  // final bool? obscureText;
  final Color? prefixIconColor, hintColor, fillColor, borderColor;
  TextEditingController? controller;
  // String? Function(String?)? validator;
  void Function(String)? onchange;
  // bool? suffix_divider;
  // final void Function()? onclick;
  List<TextInputFormatter>? inputFormatters;
  String? hinttext;
  CustomTextSearchField({
    Key? key,
    this.hinttext,
    this.onPrefixTap,
    this.borderColor,
    this.prefixImage,
    this.fillColor,
    this.hintColor,
    this.prefixIconColor,
    // this.myFocusNode,

    this.controller,
    this.onchange,
    this.keyboardType,
    this.sufixImage,
    this.inputFormatters,
  }) : super(key: key);

  @override
  State<CustomTextSearchField> createState() => _CustomTextSearchFieldState();
}

class _CustomTextSearchFieldState extends State<CustomTextSearchField> {
  TextEditingController search_controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Material(
        color: AppColors.WHITE_COLOR,
        elevation: 5.0,
        shadowColor: Colors.blue.withOpacity(0.3),
        borderRadius: BorderRadius.circular(50.sp),
        child: TextFormField(
            onTap: () {
              FocusScope.of(context).unfocus();
              Utils.showCustomBottomSheet(
                  context: context,
                  bottomSheet: FilterBottomSheet(
                    ontap: () {
                    
                    
                    
                      FocusManager.instance.primaryFocus?.unfocus();
                      Get.back();
                      Get.toNamed(Paths.FILTER_SEARCH_SCREEN_ROUTE);
                      search_controller.clear();
                      FocusScope.of(context).unfocus();
                    },
                  ));
            },
            readOnly: true,
            keyboardType: widget.keyboardType,
            onChanged: widget.onchange,
            controller: widget.controller,
            inputFormatters: widget.inputFormatters,
            style: TextStyle(fontSize: 14.sp, color: AppColors.BLACK_COLOR),
            decoration: InputDecoration(
              // filled: true,
              // fillColor: AppColors.WHITE_COLOR,
              // enabledBorder: OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(50.sp),
              //     borderSide: BorderSide(
              //         width: 1,
              //         color:  AppColors.BLACK_COLOR)),
              // focusedBorder: OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(50.sp),
              //     borderSide: BorderSide(
              //         width: 1,
              //         color: widget.borderColor ?? AppColors.BLACK_COLOR)),
              // focusedErrorBorder: OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(50.sp),
              //     borderSide: const BorderSide(color: AppColors.RED_COLOR)),
              // errorBorder: OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(50.sp),
              //     borderSide: const BorderSide(color: AppColors.RED_COLOR)),
              contentPadding: EdgeInsets.all(15.sp),

              hintText: widget.hinttext ?? AppStrings.SEARCH,
              hintStyle: const TextStyle(color: AppColors.BLACK_COLOR, fontSize: 15),
              border: InputBorder.none,
              isDense: true,

              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                child: Image.asset(
                  AssetPaths.SEARCH_ICON,
                  scale: 4,
                  color: AppColors.BLACK_COLOR,
                ),
              ),

              prefixIconConstraints: const BoxConstraints(),
              suffixIcon: widget.hinttext == null
                  ? GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        Utils.showCustomBottomSheet(
                            context: context,
                            bottomSheet: FilterBottomSheet(
                              ontap: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                Get.back();
                                Get.toNamed(Paths.FILTER_SEARCH_SCREEN_ROUTE);
                                search_controller.clear();
                                FocusScope.of(context).unfocus();
                              },
                            ));
                      },
                      child: Image.asset(
                        AssetPaths.FILTER_ICON,
                        scale: 4,
                        color: AppColors.RED_COLOR,
                      ),
                    )
                  : null,
            )));
  }
}
