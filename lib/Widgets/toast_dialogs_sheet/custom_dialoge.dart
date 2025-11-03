import 'package:emmet/Widgets/Check%20Box/custom_checkbox.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:emmet/utils/assets_paths.dart';

class CustomDialogs extends StatefulWidget {
  String? Heading;
  Widget? child;
  CustomDialogs({super.key, this.Heading, this.child});

  @override
  State<CustomDialogs> createState() => _CustomDialogsState();
}

class _CustomDialogsState extends State<CustomDialogs>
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

            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 50,
                    child: Container(
                      margin: EdgeInsets.zero,
                      // height: 40,
                      decoration: const BoxDecoration(
                          // color: AppColors.RED_COLOR,
                          gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.RED_COLOR,
                                AppColors.BLACK_COLOR
                              ]),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(
                            width: 40,
                          ),
                          Text(
                            widget.Heading!,
                            style:
                                TextStyle(color: Colors.white, fontSize: 18.sp),
                          ),
                          IconButton(
                              onPressed: () {
                                Get.back();
                              },
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              )),
                        ],
                      ),
                    ),
                  ),
                  // const SizedBox(
                  //   height: 60,
                  // ),
                widget.  child!,
                  // CheckBoxWidget(
                  //   title: 'Lorem Ipsum ',
                  //   onCheckBoxStateChanged: (value) {},
                  //   isChecked: false,
                  // ),
                  // CheckBoxWidget(
                  //   title: 'Lorem Ipsum ',
                  //   onCheckBoxStateChanged: (value) {},
                  //   isChecked: false,
                  // ),
                  // CheckBoxWidget(
                  //   title: 'Lorem Ipsum ',
                  //   onCheckBoxStateChanged: (value) {},
                  //   isChecked: false,
                  // ),
                  // CheckBoxWidget(
                  //   title: 'Lorem Ipsum ',
                  //   onCheckBoxStateChanged: (value) {},
                  //   isChecked: false,
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: CustomTextField(
                  //     border_radius: 10,
                  //     fillColor: AppColors.GREY_COLOR,
                  //     borderColor: AppColors.TRANSPARENT_COLOR,
                  //     // fillColor: Colors.grey.withOpacity(.1),
                  //     hint: 'Why do you want to report ?',
                  //     // isMultiLine: true,
                  //     lines: 3,
                  //     // maxLines: 3,
                  //   ),
                  // ),
                  // GestureDetector(
                  //   onTap: () {
                  //     Get.back();
                  //   },
                  //   child: Container(
                  //     height: 50,
                  //     margin: const EdgeInsets.all(12).r,
                  //     decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(30),
                  //         color: AppColors.RED_COLOR),
                  //     child: CustomText(
                  //       text: 'Submit',
                  //       align: Alignment.center,
                  //       color: AppColors.WHITE_COLOR,
                  //     ),
                  //   ),
                  // )
                ],
              ),
            ),
          ),
        ));
  }

  Widget header_widget() {
    return InkWell(
      onTap: () {
        _animationController!.reverse();
        Get.back();
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment: Alignment.centerRight,
          child: Image.asset(
            AssetPaths.CROSS_ICON,
            scale: 4,
          ),
        ),
      ),
    );
  }
}
