import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/utils.dart';


class ImagePickerBottomSheet extends StatelessWidget {
   final Function(File)? setFile;

  const ImagePickerBottomSheet({super.key, this.setFile});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        // decoration: const BoxDecoration(
        //   gradient: LinearGradient(
        //       begin: Alignment.topCenter,
        //       end: Alignment.bottomCenter,
        //       colors: [
        //     AppColors.GREEN_COLOR,
        //     AppColors.BLUE_COLOR,
        //   ])),
      // height: 0.13.sh,
      width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading:  const Icon(
                Icons.photo_camera,
                color: AppColors.RED_COLOR,
              ),
              title: CustomText(
                text: "CAMERA",
                color: AppColors.BLACK_COLOR,
                // textAlign: TextAlign.start,
                fontWeight: FontWeight.w500,
              ),
              onTap: () => Utils.openImagePicker(
                source: ImageSource.camera,
                context: context,
                setFile: setFile,
              ),
            ),
            const Divider(color: AppColors.BLACK_COLOR),
            ListTile(
              leading:  const Icon(
                Icons.photo_library,
                color: AppColors.RED_COLOR,
              ),
              title: CustomText(
                text: "GALLERY",
                color: AppColors.BLACK_COLOR,
                // textAlign: TextAlign.start,
                fontWeight: FontWeight.w500,
              ),
              onTap: () => Utils.openImagePicker(
                source: ImageSource.gallery,
                context: context,
                setFile: setFile,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
