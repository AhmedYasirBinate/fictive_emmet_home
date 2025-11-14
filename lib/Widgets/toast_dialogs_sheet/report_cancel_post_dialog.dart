import 'dart:developer';

import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/text_fields/custom_text_field.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/custom_dialoge.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class ReportCancelPostDialog extends StatefulWidget {
  String? title, hinttext, reportUserId;
  ReportCancelPostDialog(
      {this.title, this.hinttext, this.reportUserId, super.key});

  @override
  State<ReportCancelPostDialog> createState() => _ReportCancelPostDialogState();
}

class _ReportCancelPostDialogState extends State<ReportCancelPostDialog> {
  @override
  void initState() {
    // TODO: implement initState
    print("huzaifa${widget.reportUserId}");
    super.initState();
  }

  var option;
  bool visible = false;
  final reason_controller = TextEditingController();

  final gkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return CustomDialogs(
        Heading: widget.title,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: gkey,
            child: Column(
              children: [
                custom_row('a'),
                custom_row('b'),
                custom_row('c'),
                custom_row('d'),
                SizedBox(height: 5.h),
                text_field(),
                SizedBox(height: 10.h),
                Consumer<CoreProvider>(builder: (context, val, _) {
                  if (val.reportUserState == States.success) {
                    val.initState();
                    Future.delayed(const Duration(milliseconds: 50)).then((value) {
                      val.myClientsData!.data!.removeWhere(
                          (element) => element!.Id == widget.reportUserId);
                      Get.back();
                    });
                  }
                  return val.reportUserState == States.loading
                      ? const CircularProgressIndicator(
                          backgroundColor: AppColors.WHITE_COLOR,
                          color: AppColors.RED_COLOR,
                        )
                      : GestureDetector(
                          onTap: () {
                            if (option == null) {
                              log(option.toString());
                              Toast_Message(
                                  toastmsg: "Kindly select the reason");
                            } else if (gkey.currentState!.validate()) {
                              // Get.back();
                              // print(widget.reportUserId);
                              val.reportUser({
                                "repoted_user_id": widget.reportUserId,
                                "reason": AppStrings.LOREM_IPSUM
                              });
                            }
                          },
                          child: CustomButton(text: AppStrings.SUBMIT));
                })
              ],
            ),
          ),
        ));
  }

  Widget text_field() {
    return Visibility(
      visible: visible,
      child: CustomTextField(
          // is_hint: true,
          // filled: true,
          fillColor: const Color.fromARGB(255, 237, 235, 235),
          hint: widget.hinttext ?? "",
          // textColor: AppColors.BLACK_COLOR,
          // borderRadius: 15,
          border_radius: 10,
          // fillColor: AppColors.GREY_COLOR,
          borderColor: AppColors.TRANSPARENT_COLOR,
          lines: 5,
          prefixRIghtPadding: 10.w,
          inputFormatters: [LengthLimitingTextInputFormatter(275)],
          controller: reason_controller,
          validator: (value) {
            return FieldValidator.validateEmpty(label: "Reason", value: value!);
          }),
    );
  }

  Widget custom_row(value) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        radio_button(value),
        text_widget(),
      ],
    );
  }

  Widget radio_button(value) {
    return Radio(
      activeColor: AppColors.RED_COLOR,
      visualDensity: const VisualDensity(
          horizontal: VisualDensity.minimumDensity,
          vertical: VisualDensity.minimumDensity),
      value: value,
      groupValue: option,
      onChanged: (value) {
        setState(() {
          if (value == "d") {
            visible = true;
          } else {
            visible = false;
          }
          print(value);
          option = value!;
        });
      },
    );
  }

  Widget text_widget() {
    return CustomText(
      fontsize: 14,
      text: AppStrings.LOREM_IPSUM,
    );
  }
}
