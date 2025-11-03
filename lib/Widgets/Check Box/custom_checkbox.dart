import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_color.dart';

typedef OnCheckBoxStateChanged = Function(bool? value);

///Custom CheckBoxes Used in App

class CheckBoxWidget extends StatefulWidget {
  final bool isChecked;
  final String title;
  final OnCheckBoxStateChanged onCheckBoxStateChanged;

  const CheckBoxWidget({
    super.key,
    required this.isChecked,
    required this.title,
    required this.onCheckBoxStateChanged,
  });

  @override
  CheckBoxWidgetState createState() => CheckBoxWidgetState();
}

class CheckBoxWidgetState extends State<CheckBoxWidget> {
  late bool _isChecked;

  @override
  void initState() {
    super.initState();
    _isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        GestureDetector(
          onTap: () {
            setState(() {
              _isChecked = !_isChecked;
            });
            widget.onCheckBoxStateChanged(_isChecked);
          },
          child: Container(
            width: 30.0, // Set the width of the checkbox
            height: 30.0, // Set the height of the checkbox
            margin:const  EdgeInsets.only(left: 12,top: 5,bottom: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: _isChecked ? AppColors.RED_COLOR : AppColors.GREY_COLOR,
              border: Border.all(
                color: _isChecked ? AppColors.RED_COLOR : AppColors.TRANSPARENT_COLOR,
                width: 2.0, // Border width
              ),
            ),
            child: _isChecked
                ? const Icon(
                    Icons.check,
                    color: AppColors.WHITE_COLOR,
                    size: 20.0, // Size of the checkmark icon
                  )
                : null,
          ),
        ),
      const  SizedBox(
          width: 10,
        ),
        Text(
          widget.title,
          style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.BLACK_COLOR,
              fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}