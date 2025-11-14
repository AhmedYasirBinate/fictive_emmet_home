import 'package:emmet/Widgets/app_bars/custom_app_bar.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackgroundImage extends StatelessWidget {
  final String? title;
  bool? resizeToAvoidBottomInset;
  final String? leading;
  final String? action;
  // final Widget? actionWidget;
  final String? actionText;
  bool? is_bottomNav;
  void Function()? onclickLead, onclickAction;
  final Widget child;
  Widget? drawer;
  Key? globalkey;
  bool? is_registration;
  BackgroundImage({
    Key? key,
    required this.child,
    // this.actionWidget,
    this.is_registration = false,
    this.is_bottomNav = false,
    this.title,
    this.leading,
    this.action,
    this.resizeToAvoidBottomInset,
    this.onclickLead,
    this.onclickAction,
    this.actionText,
    this.drawer,
    this.globalkey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
  
    return Stack(
      children: [
        Container(
            width: 1.sw,
            height: 1.sh,
            decoration: BoxDecoration(
              
              image: is_registration == true
                  ?  const DecorationImage(
                    opacity: 0.3,
                    
                      image: ExactAssetImage(AssetPaths.SPLASH_BACKGROUND_IMAGE),
                      fit: BoxFit.fill)
                  : null,
              color: is_registration == false
                  ? AppColors.HOME_BACKGROUND_COLOR
                  : const Color.fromARGB(255, 231, 225, 225),
            ),
            child: is_bottomNav == false ? 
            // is_registration==true? BackdropFilter(
            //    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            //   child: scaffoldWidget(context)):
               scaffoldWidget(context) : child),
      ],
    );
  }

  Widget scaffoldWidget(context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        backgroundColor: AppColors.TRANSPARENT_COLOR,
        appBar: CustumAppBar(
          context,
          title,
          leading,
          onclickLead,
          action,
          onclickAction,
          is_registration,
        ),
        body: child,
        drawer: drawer,
        key: globalkey
        // bottomNavigationBar: ,
        );
  }
}
