import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomAppExitDialog extends StatefulWidget {
  void Function()? ontap;
  String? message;
  String text2;
  bool? showProgressBar;
  String? btntext1;
  String? btntext2;
  CustomAppExitDialog(
      {this.ontap,
      Key? key,
      this.message,
      required this.text2,
      showProgressBar = false})
      : super(key: key);

  @override
  _CustomAppExitDialogState createState() => _CustomAppExitDialogState();
}

class _CustomAppExitDialogState extends State<CustomAppExitDialog>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Animation<double>? _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _scaleAnimation =
        CurvedAnimation(parent: _animationController!, curve: Curves.easeIn);
    _animationController!.addListener(() {
      setState(() {});
    });
    _animationController!.forward();
  }

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation!,
      child: Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.WHITE_COLOR)),
        child: Container(
          // height: 320,
          // padding: const  EdgeInsets.all(15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.WHITE_COLOR)),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                      padding: const EdgeInsets.all(8.0).r,
                      // alignment: Alignment.topRight,
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.close,
                        color: AppColors.RED_COLOR,
                        size: 22.sp,
                      )),
                ),
                CustomText(
                  text: widget.message,
                  is_alignLeft: false,
                  // align: Alignment.center,
                ),
                5.verticalSpace,
                Padding(
                  padding: const EdgeInsets.all(8.0).r,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: CustomButton(
                          onclick: () {
                            Get.back();
                          },
                          text: AppStrings.CANCEL,
                          // width: 0.35.sw,
                          color: AppColors.DARK_GREY_COLOR,
                          textcolor: AppColors.WHITE_COLOR,
                        ),
                      ),
                      10.horizontalSpace,
                      Expanded(
                        child: widget.showProgressBar == true
                            ? const CircularProgressIndicator(
                                backgroundColor: AppColors.WHITE_COLOR,
                                color: AppColors.RED_COLOR,
                              )
                            : CustomButton(
                                text: widget.text2,
                                onclick: widget.ontap,
                                // width: 0.35.sw,
                                color: AppColors.RED_COLOR,
                                textcolor: AppColors.WHITE_COLOR,
                              ),
                      )
                    ],
                  ),
                ),
                5.verticalSpace,
              ]),
        ),
      ),
    );
  }
}
