import 'dart:io';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePictureWidget extends StatelessWidget {
  final File? profileImage;
  final Function(File)? setFile;
  Function()? onTap;
  final String? profileImageUrl;
  bool? is_pickImage, upload_icon;
  Color? borderColor;
  double? size, borderWidth;
  String? assetPath;

  ProfilePictureWidget({super.key, 
    this.profileImage,
    this.setFile,
    this.profileImageUrl,
    this.is_pickImage = false,
    this.borderColor,
    this.assetPath,
    this.onTap,
    this.upload_icon = false,
    this.borderWidth,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return _getImage(context);
  }

  Widget _getImage(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
          () => is_pickImage == true
              ? Utils.showImageSourceSheet(context: context, setFile: setFile)
              : null,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _cameraIcon(),
          is_pickImage == true
              ? profileImage != null
                  ? const SizedBox.shrink()
                  : Image.asset(
                      AssetPaths.CAMERA_ICON,
                      scale: 3,
                    )
              : const SizedBox.shrink(),
          upload_icon == true
              ? Padding(
                  padding: EdgeInsets.only(left: 0.22.sw, top: .09.sh),
                  child: GestureDetector(
                      onTap: () => Utils.showImageSourceSheet(
                          context: context, setFile: setFile),
                      child: CircleAvatar(
                        radius: 14.5,
                        backgroundColor: AppColors.RED_COLOR,
                        child: CircleAvatar(
                            radius: 13,
                            backgroundColor: AppColors.WHITE_COLOR,
                            child: Image.asset(
                              AssetPaths.UPLOAD_ICON,
                              scale: 4,
                              color: AppColors.RED_COLOR,
                            )),
                      )),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _cameraIcon() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
            color: borderColor ?? AppColors.RED_COLOR, width: borderWidth ?? 7),
      ),
      child: Container(
        height: size ?? 100.h,
        width: size ?? 100.w,
        decoration: BoxDecoration(
            color: AppColors.BLACK_COLOR,
            shape: BoxShape.circle,
            image:
                // DecorationImage(
                //   image: AssetImage(assetPath!),
                //   fit: BoxFit.cover,
                // )

                profileImage != null
                    ? DecorationImage(
                        image: FileImage(profileImage!),
                        fit: BoxFit.cover,
                      )
                    : profileImageUrl != null
                        ? DecorationImage(
                            image: NetworkImage(
                                dotenv.get('IMAGE_URL') + profileImageUrl!),
                            fit: BoxFit.cover,
                          )
                        : assetPath != null
                            ? DecorationImage(
                                image: AssetImage(assetPath!),
                                fit: BoxFit.cover,
                              )
                            : null),
      ),
    );
  }
}
