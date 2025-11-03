// import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
// import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// import '../../Modules/Home Module/Home/view/property_details_screen.dart';
// import '../../Modules/Home Module/Home/view/save_to_watch_later_screen.dart';
// import '../../main.dart';
// import '../../utils/app_constant.dart';
// import '../../utils/app_strings.dart';
// import 'firebase_messaging_service.dart';

// class DynamicLinkProvider {
//   // create link
//   Future<String> createLink({String? refCode, String? propertyId}) async {
//     final String url =
//         "https://com.fictive.property.home?propertyId=$propertyId";

//     final DynamicLinkParameters dynamicLinkParams = DynamicLinkParameters(
//       link: Uri.parse(url.toString()),
//       uriPrefix: "https://propertyhomes.page.link",
//       androidParameters: const AndroidParameters(
//           packageName: "com.fictive.property.home", minimumVersion: 0),
//       iosParameters: const IOSParameters(
//           bundleId: "com.fictive.property.home", minimumVersion: "0"),
//     );

//     final FirebaseDynamicLinks link = FirebaseDynamicLinks.instance;

//     final refLink = await link.buildShortLink(dynamicLinkParams);
//     print(refLink.shortUrl);
//     return refLink.shortUrl.toString();
//   }

//   initializeDynamicLink() async {
//     try {
//       // final initialLink = await dynamicLinks.getInitialLink();
//       final firebaseDynamicLinkInstance =
//           await FirebaseDynamicLinks.instance.getInitialLink();
//       if (firebaseDynamicLinkInstance == null) return;
//       handleDeepLink(
//           queryParam: firebaseDynamicLinkInstance.link.queryParameters);
//     } catch (e) {
//       print("error is " + e.toString());
//       // Error
//     }


//   }

//   FirebaseDynamicLinks dynamicLinks = FirebaseDynamicLinks.instance;

//   Future<void> initDynamicLinks() async {
//     dynamicLinks.onLink.listen((dynamicLinkData) {
//       // Listen and retrieve dynamic links here
//       final String deepLink = dynamicLinkData.link.toString(); // Get DEEP LINK

//       // Ex: product/013232
//       if (deepLink.isEmpty) return;
//       handleDeepLink(queryParam: dynamicLinkData.link.queryParameters);
//     }).onError((error) {
//       print('onLink error');
//       print(error.message);
//     });
//     initializeDynamicLink();
//   }

//   void handleDeepLink({Map<String, dynamic>? queryParam}) {
//     if (queryParam != null) {
//       // AppDialogs.showToast(message: "query param s"+queryParam.toString());
//       // AppNavigation.navigateToRemovingAll(
//       //     StaticData.navigatorKey.currentContext!,
//       //     PropertyDetails(
//       //         fromDeepLink: true,
//       //         itemIndex: int.parse(queryParam[NetworkStrings.ITEM_INDEX]),
//       //         isMyProperty: true,
//       //         fromMls:
//       //         stringToBoolConverter(queryParam[NetworkStrings.FROM_MLS]),
//       //         title: 'property',
//       //         propertyId: queryParam[NetworkStrings.PROPERTY_ID]));
// print("Deep Link Navigation");
// print(queryParam['propertyId']);
// Fluttertoast.showToast(msg: "dhdhdhdhd");
//       Navigator.push(
//           AppNavigatorKey.navigatorKey.currentContext!,
//           MaterialPageRoute(
//               builder: (context) =>
//                    PropertyDetails(
//                       id: queryParam['propertyId']   ,
//                     )
//               ));
//     }

//     // navigate to detailed product screen
//   }
// }
