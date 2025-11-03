import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppLogo extends StatelessWidget {
  double? scale;
  AppLogo({Key? key, this.scale}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Image.asset(AssetPaths.LOGO_IMAGE, scale: scale ?? 3.5.sp);
  }
}
