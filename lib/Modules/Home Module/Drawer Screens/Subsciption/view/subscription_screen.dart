// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:emmet/Modules/Payment%20Module/Controller/payment_controller.dart';
// // import 'package:emmet/Widgets/toast_dialogs_sheet/custom_feedback_reason.dart';
// import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
// import 'package:emmet/utils/Routes/app_routes.dart';
// import 'package:emmet/utils/app_color.dart';
// import 'package:emmet/utils/app_constant.dart';
// import 'package:emmet/utils/app_padding.dart';
// import 'package:emmet/utils/app_strings.dart';
// import 'package:emmet/utils/assets_paths.dart';
// import 'package:emmet/Widgets/button_widgets/custom_button.dart';
// import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
// import 'package:emmet/Widgets/text_widgets/text_widget.dart';
// import 'package:get/get.dart';



// class SubscriptionScreen extends StatefulWidget {
//   SubscriptionScreen({super.key});

//   @override
//   State<SubscriptionScreen> createState() => _SubscriptionScreenState();
// }

// class _SubscriptionScreenState extends State<SubscriptionScreen> {
//   TextEditingController reason_controller = TextEditingController();
//     final GlobalKey<FormState> reason_key = GlobalKey<FormState>();

//   int _current = 0;

//   List sliders = [1, 2, 3];

//   @override
//   Widget build(BuildContext context) {
//     return BackgroundImage(
//       resizeToAvoidBottomInset: false,
//         leading: AssetPaths.BACK_ICON,
//         onclickLead: () {
//           // AppConstant.zoom_index=0;
//           // Get.off(DrawerScreen(index: 0,search: true,));
//         },
//         is_registration: false,
//         title: AppStrings.SUBSCRPTION,
//         child:Obx(() =>  Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 15),
//               child: CustomText(
//                 is_alignLeft: false,
//                 text: AppStrings.CHOOSE_YOUR_PACKAGE_TEXT,
//                 color: AppColors.DARK_BLUE_COLOR,
//               ),
//             ),
//             slider_container(),
//             SizedBox(height: 15.h),
//             slider_dots(),
//             Spacer(),
//            PaymentController.i. is_subscribe.value == true
//                 ? Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: screeen_padding.screenPadding),
//                     child: CustomButton(
//                       text: AppStrings.UPGRADE_SUBSCRIPTION_TEXT,
//                       onclick: (() {
//                         // setState(() {
//                           PaymentController.i. is_subscribe.value = false;
//                         // });
//                         // Get.toNamed(Paths.PAYMENT_SETTINGS_SCREEN_ROUTE,
//                         // arguments: true);
//                       }),
//                     ),
//                   )
//                 : Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: screeen_padding.screenPadding),
//                     child: CustomButton(
//                       text: AppStrings.CONTINUE_BUTTON_TEXT,
//                       onclick: (() {
//                         setState(() {});
//                         Get.toNamed(Paths.PAYMENT_SETTINGS_SCREEN_ROUTE,
//                             arguments: true);
//                       }),
//                     ),
//                   ),
//             SizedBox(height: 15.h),
//             PaymentController.i. is_subscribe.value == true
//                 ? Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: screeen_padding.screenPadding),
//                     child: CustomButton(
//                       color: AppColors.DARK_BLUE_COLOR,
//                       textcolor: AppColors.LIGHT_BLUE_COLOR,
//                       text: AppStrings.CANCEL_SUBSCRIPTION_TEXT,
//                       onclick: (() {
//                         showDialog(
//                             barrierDismissible: false,
//                             context: context,
//                             builder: (context) => CustomFeedBackReason(
//                                   controller: reason_controller,
//                                   Formkey: reason_key,
//                                   error: AppStrings.REASON_TEXT,
//                                   title: AppStrings.REASON_TEXT,
//                                   onclick: () {
//                                     final isValid =
//                                         reason_key.currentState!.validate();
//                                     if (!isValid) {
//                                       print("object");
//                                       return;
//                                     }
//                                     reason_key.currentState!.save();
//                                       print("object 312");
//                                     // setState(() {
//                                       PaymentController.i. is_subscribe.value = false;
//                                     // });
//                                       print("object before");
//                                       AppConstant.zoom_index=0;
//                                     Get.offAll(DrawerScreen(
//                                       index: 0,search: true,
//                                     ));
//                                       print("object after");
//                                     Toast_Message(
//                                         toastmsg: AppStrings
//                                             .YOUR_SUBSCRIPTION_HAS_BEEN_CANCELED_TEXT);
//                                   },
//                                 ));

//                         // Get.toNamed(Paths.PAYMENT_SETTINGS_SCREEN_ROUTE,
//                         //     arguments: true);
//                       }),
//                     ),
//                   )
//                 : SizedBox.shrink(),
//             const SizedBox(height: 15),
//           ],
//         )));
//   }

//   Widget header_widget() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
//       // height: 0.08.sh,
//       decoration: const BoxDecoration(
//           borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//           color: AppColors.GREEN_COLOR),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               SizedBox(
//                 width: 20,
//               ),
//               CustomText(
//                 text: AppStrings.PREMIUM_PACKAGE_TEXT,
//                 fontsize: 16.sp,
//                 color: AppColors.DARK_BLUE_COLOR,
//               ),
//               Image.asset(
//                 AssetPaths.ICON_CROSS,
//                 scale: 3,
//               )
//             ],
//           ),
//           SizedBox(
//             height: 5.h,
//           ),
//           CustomText(
//             text: AppStrings.DUMMY_$_TEXT + "/" + AppStrings.MONTH_TEXT,
//             fontsize: 20.sp,
//             fontWeight: FontWeight.bold,
//             color: AppColors.DARK_BLUE_COLOR,
//             is_alignLeft: false,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget slider_container() {
//     return CarouselSlider(
//       options: CarouselOptions(
//         enlargeCenterPage: true,
//         viewportFraction: 0.8,
//         enlargeFactor: 0.14,
//         height: 0.4.sh,
//         onPageChanged: (index, reason) {
//           setState(() {
//             _current = index;
//           });
//         },
//       ),
//       items: sliders.map((i) {
//         return Builder(
//           builder: (BuildContext context) {
//             return Container(
//                 decoration: BoxDecoration(
//                     border: Border.all(width: 1, color: AppColors.GREEN_COLOR),
//                     color: AppColors.DARK_BLUE_COLOR,
//                     borderRadius: BorderRadius.circular(10)),
//                 child: Column(
//                   children: [
//                     header_widget(),
//                     SizedBox(
//                       height: 0.04.sh,
//                     ),
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: ListView.separated(
//                             physics: NeverScrollableScrollPhysics(),
//                             shrinkWrap: true,
//                             itemCount: 3,
//                             separatorBuilder: (context, index) => const Padding(
//                                   padding: EdgeInsets.all(10),
//                                   child: Divider(
//                                     height: 1,
//                                     color: AppColors.TEXT_GREY_COLOR,
//                                   ),
//                                 ),
//                             itemBuilder: (context, index) {
//                               return Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Padding(
//                                     padding:
//                                         const EdgeInsets.only(top: 8, right: 8),
//                                     child: Image.asset(AssetPaths.TICK_ICON,
//                                         scale: 4.w),
//                                   ),
//                                   SizedBox(
//                                     width: 0.6.sw,
//                                     child: CustomText(
//                                       fontsize: 12,
//                                       maxLines: 2,
//                                       text:
//                                           "The standard Lorem Ipsum passage is: Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod ",
//                                     ),
//                                   )
//                                 ],
//                               );
//                             }),
//                       ),
//                     )
//                   ],
//                 ));
//           },
//         );
//       }).toList(),
//     );
//   }

//   Widget slider_dots() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: sliders.asMap().entries.map((entry) {
//         return GestureDetector(
//           child: Container(
//             width: 10.0.w,
//             height: 10.0.h,
//             margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
//             decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: AppColors.DARK_BLUE_COLOR
//                     .withOpacity(_current == entry.key ? 0.9 : 0.4)),
//           ),
//         );
//       }).toList(),
//     );
//   }

// }
