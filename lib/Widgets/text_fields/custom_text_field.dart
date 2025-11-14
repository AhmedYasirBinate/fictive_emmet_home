import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  void Function()? onPrefixTap;
  void Function()? onTap;
  String? prefxicon;
  TextInputType? keyboardType;
  double? prefixRIghtPadding, sufixRIghtPadding, prefixLeftPadding;
  IconData? sufixicon;
  Widget? sufixImage, prefixImage;
  int? lines;
  bool readOnly, divider;
  // FocusNode? myFocusNode;
  EdgeInsetsGeometry? contentPadding;
  final String? hint, label;
  final double? fontsize, width,border_radius;
  final bool? obscureText;
  final Color? prefixIconColor, hintColor, fillColor, borderColor;
  TextEditingController? controller;
  String? Function(String?)? validator;
  void Function(String)? onchange;
  bool? suffix_divider;
  final void Function()? onclick;
  List<TextInputFormatter>? inputFormatters;
  CustomTextField({
    Key? key,
    this.onPrefixTap,
    this.prefxicon,
    this.prefixRIghtPadding,
    this.sufixRIghtPadding,
    this.borderColor,
    this.sufixicon,
    this.prefixImage,
    this.fillColor,
    this.prefixLeftPadding,
    this.border_radius,
    this.lines,
    this.obscureText = false,
    this.hintColor,
    this.hint,
    this.fontsize,
    this.width,
    this.prefixIconColor,
    // this.myFocusNode,
    this.contentPadding,
    this.onclick,
    this.controller,
    this.validator,
    this.onchange,
    this.onTap,
    this.keyboardType,
    this.sufixImage,
    this.readOnly = false,
    this.divider = true,
    this.suffix_divider = false,
    this.label,
    this.inputFormatters,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: widget.onTap,
      readOnly: widget.readOnly,
      keyboardType: widget.keyboardType,
      onChanged: widget.onchange,
      validator: widget.validator,
      controller: widget.controller,
      obscureText: widget.obscureText!,
      minLines: widget.lines ?? 1,
      maxLines: widget.lines ?? 1,
      inputFormatters: widget.inputFormatters,
      style: TextStyle(
          fontSize: widget.fontsize ?? 14.sp, color: AppColors.BLACK_COLOR),
      decoration: InputDecoration(
        alignLabelWithHint: true,
          filled: widget.fillColor != null ? true : false,
          fillColor: widget.fillColor ?? AppColors.WHITE_COLOR,
          enabledBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(widget.border_radius ?? 50.sp),
              borderSide: BorderSide(
                  width: 1,
                  color: widget.borderColor ?? AppColors.BLACK_COLOR)),
          focusedBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(widget.border_radius ?? 50.sp),
              borderSide: BorderSide(
                  width: 1,
                  color: widget.borderColor ?? AppColors.BLACK_COLOR)),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(widget.border_radius ?? 50.sp),
              borderSide: const BorderSide(color: AppColors.RED_COLOR)),
          errorBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(widget.border_radius ?? 50.sp),
              borderSide: const BorderSide(color: AppColors.RED_COLOR)),
          contentPadding: widget.prefxicon == null
              ? EdgeInsets.all(15.sp)
              : widget.contentPadding,
          hintText: widget.hint,
          // hintStyle: TextStyle(
          //     color: widget.hintColor ?? AppColors.GREY_COLOR, fontSize: 15),
          label: widget.label!=null? Text(widget.label.toString()):null,
          labelStyle: TextStyle(color:widget.hintColor?? AppColors.BLACK_COLOR, fontSize: 15,),
          border: InputBorder.none,
          isDense: true,
          errorStyle: const TextStyle(overflow: TextOverflow.visible),
          errorMaxLines: 3,
          prefixIcon: widget.prefixImage ??
              (widget.prefxicon != null
                  ? GestureDetector(
                      onTap: widget.onPrefixTap,
                      child: Container(
                        height: 25,
                        margin: EdgeInsets.only(left: 15.w, right: 10.w),
                        padding: EdgeInsets.only(
                          right: widget.prefixRIghtPadding ?? 5.w,
                          left: widget.prefixLeftPadding ?? 0,
                        ),
                        decoration: widget.divider == true
                            ? const BoxDecoration(
                                border: Border(
                                    right: BorderSide(
                                        color: AppColors.BLACK_COLOR)))
                            : null,
                        child: Image.asset(
                          widget.prefxicon!,
                          color: widget.prefixIconColor ?? AppColors.RED_COLOR,
                          scale: 3,
                        ),
                      ),
                    )
                  : null),
          prefixIconConstraints: const BoxConstraints(),
          suffixIcon: widget.sufixImage != null
              ? GestureDetector(
                  onTap: widget.onclick,
                  child: Container(
                      height: 15,
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      decoration: widget.suffix_divider == true
                          ? const BoxDecoration(
                              border: Border(
                                  left:
                                      BorderSide(color: AppColors.BLACK_COLOR)))
                          : null,
                      child: widget.sufixImage),
                )
              : null),
    );
  }
}
