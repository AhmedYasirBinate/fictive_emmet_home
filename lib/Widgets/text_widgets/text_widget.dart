import 'dart:ui';
import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomText extends StatelessWidget {
  String? text;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontsize;
   AlignmentGeometry? align;
   TextAlign? textAlign;
  
  List<FontFeature>? fontFeatures;
  final int? maxLines;

  bool is_alignLeft;
  TextDecoration? textDecoration;

  CustomText(
      {Key? key,
      this.text,
      this.color,
      this.fontWeight,
      this.textAlign,
      this.fontsize,
      this.fontFeatures,
      this.maxLines,
      this.align,
      this.is_alignLeft = true,
      this.textDecoration})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:align??( is_alignLeft ==true? Alignment.centerLeft : Alignment.center),
      child: Text(
        textAlign:is_alignLeft==false?TextAlign.center:null,
        maxLines: maxLines,
        overflow:
            maxLines != null ? TextOverflow.ellipsis : TextOverflow.visible,
        text ?? "",
        style: TextStyle(
            fontFeatures: fontFeatures,
            // height: 1.5,
            
            fontSize: fontsize ?? 14.sp,
            color: color??AppColors.BLACK_COLOR,
            fontWeight: fontWeight ?? FontWeight.normal,
            decoration: textDecoration),
      ),
    );
  }
}
