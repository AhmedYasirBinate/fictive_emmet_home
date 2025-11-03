import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../utils/app_color.dart';
import '../../../utils/assets_paths.dart';

class ContentScreen extends StatefulWidget {
  final String? title;
  const ContentScreen({super.key, this.title});

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // Initialize WebView for Android
    // if (Platform.isAndroid) {
    //   WebView.platform = AndroidWebView();
    // }

    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setBackgroundColor(Colors.transparent)
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (url) {
                setState(() {
                  _isLoading = true;
                  _opacity = 0.0;
                });
              },
              onPageFinished: (url) async {
                await _controller.runJavaScript(
                  "document.querySelector('img, .ad, .banner, #ad, #banner')?.remove();",
                );
                setState(() {
                  _isLoading = false;
                  _opacity = 1.0;
                });
              },
              onWebResourceError: (error) {
                debugPrint('WebView error: ${error.description}');
              },
            ),
          )
          ..loadRequest(Uri.parse(AppStrings.WEB_VIEW_URL));
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.title ?? Get.arguments;

    return BackgroundImage(
      is_registration: false,
      leading: AssetPaths.BACK_ICON,
      onclickLead: () => Get.back(),
      title: title,
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 300),
            child: WebViewWidget(controller: _controller),
          ),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: AppColors.RED_COLOR),
            ),
        ],
      ),
    );
  }
}
