import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  String? btnimg;
  Gradient? gradient;
  Color? color;
  final Color? textcolor;
  final double? fontsize, height, iconsize;
  final Function()? onclick;
  FontWeight? fontWeight;
  bool? is_spaceBetween,is_shadow;


  CustomButton(
      {Key? key,
      required this.text,
      this.btnimg,
      this.color,
      this.fontsize,
      this.fontWeight,
      this.gradient,
      this.height,
      this.iconsize,
      this.textcolor,
      this.onclick,
      this.is_shadow=true,
      this.is_spaceBetween = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onclick,
      child: Container(
        width: 1.sw,
        height: height ?? 0.065.sh,
        decoration:  BoxDecoration(
          gradient: gradient,
            borderRadius: BorderRadius.circular(50.sp),
            color: color??AppColors.RED_COLOR ,
            boxShadow:  is_shadow==false?null: [
             BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 10,
                blurRadius: 10
              )
            ]
          ),
        child: Row(
            mainAxisAlignment: is_spaceBetween == true
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            children: [
              btnimg != null
                  ? Padding(
                      padding: EdgeInsets.only(
                          right: is_spaceBetween == true ? 0.sp : 10.sp),
                      child: Image.asset(btnimg!, scale: iconsize ?? 4),
                    )
                  : const SizedBox(width: 0.0),
              Text(
                text,
                style: TextStyle(
                    color: textcolor ?? AppColors.WHITE_COLOR,
                    fontSize: fontsize ?? 15.sp,
                    fontWeight: fontWeight?? FontWeight.w500
                    ),
              ),
              const SizedBox(),
            ]),
        
      ),
    );
  }
}
