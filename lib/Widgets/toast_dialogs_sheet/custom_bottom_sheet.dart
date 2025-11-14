import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:emmet/utils/app_color.dart';

class CustomBottomSheet extends StatelessWidget {
  double? height;
  Widget? child;
  CustomBottomSheet({super.key, this.child, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: height??  0.27.sh,
      width: 1.sw,
      decoration: const BoxDecoration(
          color: AppColors.WHITE_COLOR,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          )),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              child: Container(
                height: 5,
                width: 0.15.sw,
                decoration: BoxDecoration(
                    color: AppColors.BLACK_COLOR,
                    borderRadius: BorderRadius.circular(50)),
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            child ?? const SizedBox.square()
          ],
        ),
      ),
    );
  }
}
