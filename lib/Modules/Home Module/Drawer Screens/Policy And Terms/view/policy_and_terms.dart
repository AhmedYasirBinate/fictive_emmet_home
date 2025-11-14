// import 'dart:io';
// import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
// import 'package:emmet/utils/app_color.dart';
// import 'package:emmet/utils/app_constant.dart';
// import 'package:emmet/utils/app_strings.dart';
// import 'package:emmet/utils/assets_paths.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:webview_flutter/webview_flutter.dart';

// bool is_privacy = true;

// class PrivacyAndTerms extends StatefulWidget {
//   PrivacyAndTerms({
//     super.key,
//   });

//   @override
//   State<PrivacyAndTerms> createState() => _PrivacyAndTermsState();
// }

// class _PrivacyAndTermsState extends State<PrivacyAndTerms> {
//   // final controller = Get.put(ContentController());
//   bool? _isLoading = true;
//   double? _opacity = 0;

//   @override
//   void initState() {
//     //  showLoader();
//     // ContentController.i
//     // .getContent( is_privacy == true?"privacy-policy" : "terms-and-condition");
//     if (Platform.isAndroid) WebView.platform = AndroidWebView();

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BackgroundImage(
//       leading: AssetPaths.BACK_ICON,
//       onclickLead: () {
//         Get.back();
//       },
//       is_registration: false,
//       title: is_privacy == true
//           ? AppStrings.PRIVACY_POLICY
//           : AppStrings.TERMS_AND_CONDITIONS,
//       child: Stack(
//         children: [
//           Opacity(
//             opacity: _opacity ?? 0,
//             child: WebView(
//               initialUrl: AppConstant.WEB_VIEW_URL,
//               onPageStarted: (String? url) {},
//               onPageFinished: (String? url) {
//                 setState(() {
//                   _opacity = 1.0;
//                   _isLoading = false;
//                   // stopLoader();
//                 });
//               },
//             ),
//           ),
//           Visibility(
//             visible: _isLoading!,
//             child: const Center(
//               child: CircularProgressIndicator(color: AppColors.GREY_COLOR),
//             ),
//           )
//         ],
//       ),
//     );
//     // Padding(
//     //   padding: const EdgeInsets.all(screeen_padding.screenPadding),
//     //   child:Obx(
//     //       () => Text(
//     //      controller.text.value,
//     //     // AppStrings.DUMMY_TEXT,
//     //     style: TextStyle(
//     //         fontSize: 12.sp, color: const Color.fromARGB(255, 179, 175, 175)),
//     //   )),
//     // ),
//   }
// }



import 'dart:io';
import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

class ContentRoutingArgument {
  String? title, contentType;
  ContentRoutingArgument({this.title, this.contentType});
}

class PrivacyAndTerms extends StatefulWidget {
  final String? title, contentType;

  const PrivacyAndTerms({Key? key, this.title, this.contentType})
    : super(key: key);

  @override
  State<PrivacyAndTerms> createState() => _PrivacyAndTermsState();
}

class _PrivacyAndTermsState extends State<PrivacyAndTerms> {
  double? _opacity = 0;
  // TermsPrivacyBloc _termsPrivacyBloc = TermsPrivacyBloc();
  Future? _getContentData;
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();

    // Platform-specific initialization
    // if (Platform.isAndroid) {
    // WebView.platform = SurfaceAndroidWebView();
    // } else if (Platform.isIOS) {
    // WebView.platform = CupertinoWebView();
    // }

    // _webViewController = WebViewController()
    // ..setJavaScriptMode(JavaScriptMode.unrestricted)
    // ..setNavigationDelegate(
    // NavigationDelegate(
    // onPageStarted: (String url) {
    // if (_opacity == 0.0) {
    // setState(() {
    // _opacity = 1.0;
    // });
    // }
    // },
    // onPageFinished: (String url) {
    // if (_opacity == 0.0) {
    // setState(() {
    // _opacity = 1.0;
    // });
    // }
    // },
    // ),
    // );

    // getContentData();

    // _getContentData = _termsPrivacyBloc.contentMethod(
    //   context: context,
    //   contentType: widget.contentType ?? "",
    // );

    _webViewController =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (String url) {
                if (_opacity == 0.0) {
                  setState(() {
                    _opacity = 1.0;
                  });
                }
              },
              onPageFinished: (String url) {
                if (_opacity == 0.0) {
                  setState(() {
                    _opacity = 1.0;
                  });
                }
              },
            ),
          );
  }

  // getContentData() async {
  // _getContentData = _termsPrivacyBloc.contentMethod(
  // context: context, contentType: widget.contentType ?? "");
  // }

  @override
  Widget build(BuildContext context) {
    // return BaseScreenWidget(
    // appBar: appBarWithLeading(
    // appBarTitle: widget.title ?? "",
    // context: context,
    // isLeading: true,
    // ),
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            // AppNavigation.navigatorPop(context);
            Get.back();
          },
          // child: Image.asset(AssetPaths.backIcon, scale: 3),
          child: const Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: AppColors.WHITE_COLOR,
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(right: 60),
          child:
          //  CustomText(
          //   text: widget.title,
          //   color: AppColors.blackColor,
          //   fontWeight: FontWeight.bold,
          //   align: Alignment.center,
          //   fontsize: 18.sp,
          // ),
          Text(
            widget.title ?? "",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.BLACK_COLOR,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),
          ),
        ),
      ),
      body: _termsPrivacyWidget(),
    );
    // body: _termsPrivacyWidget(),
    // );
  }

  Widget _termsPrivacyWidget() {
    return FutureBuilder<dynamic>(
      future: _getContentData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else {
          if (snapshot.data != null) {
            _webViewController.loadRequest(
              // Uri.parse(snapshot.data['url']['data']),
              Uri.parse(
                snapshot.data['url']['data'] ?? 'https://www.google.com',
              ),
              // snapshot.data['url']['data'] ?? 'www.google.com',
            );

            return Opacity(
              opacity: _opacity ?? 0,
              child: WebViewWidget(controller: _webViewController),
            );
          } else {
            return const Center(child: Text("Data Not Found"));
          }
        }
      },
    );
  }
}
