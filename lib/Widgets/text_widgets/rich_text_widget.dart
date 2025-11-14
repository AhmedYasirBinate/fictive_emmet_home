import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../utils/app_color.dart';

class RichTextWidget extends StatelessWidget {
  final String? text, subText;
  final Color? subTextColor;
  final double? fontSize;
  FontWeight? fontWeight;
  final VoidCallback? onSubTextPress;
  final bool isSubTextUnderline;

  RichTextWidget(
      {super.key, this.text,
      this.fontWeight,
      this.subText,
      this.onSubTextPress,
      this.subTextColor,
      this.fontSize,
      this.isSubTextUnderline = true});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: TextStyle(
            color: AppColors.BLACK_COLOR,
            fontWeight:fontWeight?? FontWeight.w500,
            fontSize: fontSize ?? 16),
        children: <TextSpan>[
          TextSpan(
            recognizer: TapGestureRecognizer()..onTap = onSubTextPress,
            text: subText,
            style: TextStyle(
              color: subTextColor ?? AppColors.BLACK_COLOR,
              fontWeight: FontWeight.w500,
              fontSize: fontSize ?? 16,
              decoration: subTextColor == null || isSubTextUnderline
                  ? TextDecoration.underline
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
