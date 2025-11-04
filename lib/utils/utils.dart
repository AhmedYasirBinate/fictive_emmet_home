import 'dart:convert';
import 'dart:io';
// import 'package:file_picker/file_picker.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/image_picker_bottom_sheet.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:receipt/Widgets/toast_dialogs_sheet/image_picker_bottom_sheet.dart';
// import 'package:receipt/utils/app_color.dart';

class Utils {
  ///-------------------- Image Picker Bottom Sheet (Image Picker and Cropper) -------------------- ///
  static void showImageSourceSheet({
    BuildContext? context,
    final Function(File)? setFile,
  }) {
    showModalBottomSheet(
      context: context!,
      builder: (BuildContext context) {
        return ImagePickerBottomSheet(setFile: setFile);
      },
    );
  }

  void prettyPrintJson(dynamic jsonObject) {
    const encoder = JsonEncoder.withIndent('  '); // 2-space indentation
    final prettyString = encoder.convert(jsonObject);
    debugPrint(prettyString);
  }

  static void showCustomBottomSheet({
    BuildContext? context,
    required Widget bottomSheet,
  }) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      context: context!,
      builder: (BuildContext context) {
        return bottomSheet;
      },
    );
  }

  static Future openImagePicker({
    ImageSource? source,
    BuildContext? context,
    Function(File)? setFile,
    bool action = true,
  }) async {
    FocusScope.of(context!).unfocus();
    action == true ? Get.back() : null;
    try {
      final image = await ImagePicker().pickImage(
        source: source!,
        imageQuality: 50,
      );
      if (image != null) {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
        print(image.path);
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
        cropImage(image: image.path, setFile: setFile, context: context);
      }
    } catch (e) {
      print(e.toString() + "5455555555555555555555555555555555555555555");
    }
  }

  // static Future openFilePicker(
  //     {BuildContext? context, Function(String)? setFile}) async {
  //   FocusScope.of(context!).unfocus();
  //   // Pop : To close Image Selection Dialog
  //   // Navigation.pop(context);
  //   try {
  //     final file = await FilePicker.platform.pickFiles(
  //       type: FileType.custom,
  //       allowedExtensions: ['pdf'],
  //     );
  //     if (file != null) {
  //       print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
  //       print(file.files.single.path);
  //       print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
  //       print(file.files.single.name);
  //       setFile!(file.files.single.name);
  //       print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");

  //       // cropImage(image: image.path, setFile: setFile, context: context);
  //     }
  //   } catch (e) {
  //     print(e.toString() + "5455555555555555555555555555555555555555555");
  //   }
  // }

  static void cropImage({
    final image,
    Function(File)? setFile,
    BuildContext? context,
  }) async {
    try {
      CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: image,
        // aspectRatioPresets: [
        //   CropAspectRatioPreset.square,
        //   CropAspectRatioPreset.ratio3x2,
        //   CropAspectRatioPreset.original,
        //   CropAspectRatioPreset.ratio4x3,
        //   CropAspectRatioPreset.ratio16x9,
        // ],
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: "Home",
            toolbarColor: AppColors.RED_COLOR,
            toolbarWidgetColor: AppColors.WHITE_COLOR,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          IOSUiSettings(minimumAspectRatio: 1.0),
        ],
      );
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      print(croppedFile);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      print(croppedFile!.path);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      File _image = File(croppedFile.path);
      print(_image);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      // print(_image);
      setFile!(_image);
      print(setFile);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    } catch (e) {
      print(e.toString());
    }
  }

  // ///-------------------- Show Date Picker -------------------- ///
  static Future<DateTime?> displayDatePicker({
    DateTime? date,
    DateTime? lastDate,
    DateTime? firstDate,
    BuildContext? context,
  }) async {
    try {
      date =
          await showDatePicker(
            context: context!,
            initialDate: date ?? DateTime.now(),
            firstDate: firstDate ?? DateTime(1900, 01, 01),
            lastDate: lastDate ?? DateTime(3000, 01, 01),
          ) ??
          (lastDate == null ? date : null);
    } catch (e) {
      print(e.toString());
    }
    return date;
  }

  // /-------------------- Show Time Picker -------------------- ///
  static Future<TimeOfDay?> displayTimePicker({
    TimeOfDay? time,
    BuildContext? context,
  }) async {
    try {
      time =
          await showTimePicker(
            initialTime: time ?? TimeOfDay.now(),
            context: context!,
          ) ??
          null;
    } catch (e) {
      print(e.toString());
    }
    return time;
  }

  ///-------------------- Toast -------------------- ///
  static void showToast({String? message}) {
    CustomToast().showToast(message: message!);
  }

  ///-------------------- Format Date -------------------- ///
  static String formatDate({String? pattern, DateTime? date}) {
    DateFormat _dateFormat = DateFormat(pattern);
    return _dateFormat.format(date ?? DateTime.now());
  }

  static String maskCardNumber(String inputString) {
    // Split the input string into segments
    List<String> segments = inputString.split(' ');

    // Mask the first three segments with asterisks
    for (int i = 0; i < 3; i++) {
      segments[i] = "****";
    }

    // Join the segments back together with spaces
    String maskedString = segments.join(' ');

    return maskedString;
  }
}
