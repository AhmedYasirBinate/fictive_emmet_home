import 'dart:developer';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:emmet/Modules/Subscription/model/subscription_model.dart';
import 'package:emmet/Widgets/button_widgets/custom_button.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../utils/utils.dart';
import '../../data/core_module/provider/core_provider.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});
  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _current = 0;
  List duartion = ["Monthly", "Quarterly", "Yearly"];
  List prices = [
    "\$9.99",
    "\$49.99",
    "\$99.99",
  ];
  List sliders = [0, 1, 2];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().getSubscription(SubscriptionsModel());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: Get.arguments == null ? null : AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppStrings.SUBSCRPTION,
      child: Consumer<CoreProvider>(builder: (context, val, _) {
        return val.getSubscriptionsState == States.loading
            ? const Center(
                child: CircularProgressIndicator(
                  backgroundColor: AppColors.WHITE_COLOR,
                  color: AppColors.RED_COLOR,
                ),
              )
            : val.getSubscriptionsState == States.success
                ? Column(
                    children: [
                      Stack(
                        children: [
                          SizedBox(
                            height: 0.52.sh,
                          ),
                          slider_container(
                              subscriptionsModelData: val.subscriptiondata),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 0.3.sw),
                              child: Consumer<CoreProvider>(
                                  builder: (context, val, _) {
                                if (val.buySubscriptionsState ==
                                    States.success) {
                                  Future.delayed(
                                          const Duration(milliseconds: 50))
                                      .then((value) {
                                    Get.offAllNamed(Paths
                                        .BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
                                    //  val.userdata!.data!.isSubscribed = 1;
                                    Utils.showToast(
                                        message:
                                            "Subscription purchased successfully");
                                  });

                                  val.initState();
                                }
                                return val.buySubscriptionsState ==
                                        States.loading
                                    ? const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          CircularProgressIndicator(
                                            backgroundColor:
                                                AppColors.WHITE_COLOR,
                                            color: AppColors.RED_COLOR,
                                          ),
                                        ],
                                      )
                                    : CustomButton(
                                        onclick: () {
                                          val.buySubscription({
                                            "package_id": val.subscriptiondata!
                                                .data![_current]!.packageId
                                          });
                                          // Toast_Message(
                                          //     toastmsg: Get.arguments == null
                                          //         ? "Congratulation you have successfully avail the subscription."
                                          //         : "Congratulations your subscription plan has been Updated.!");
                                          // Get.offAllNamed(
                                          //     Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE);
                                        },
                                        textcolor: AppColors.WHITE_COLOR,
                                        gradient: const LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            AppColors.RED_COLOR,
                                            AppColors.BLACK_COLOR,
                                          ],
                                        ),
                                        text: AppStrings.BUY_NOW,
                                      );
                              }),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Visibility(
                        visible: Get.arguments ?? true,
                        child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: CustomButton(
                                onclick: () => Get.offAllNamed(
                                    Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE),
                                text: AppStrings.START_7_DAYS_TRAIL)),
                      )
                    ],
                  )
                : CustomText(
                    fontWeight: FontWeight.w500,
                    fontsize: 16,
                    text: "No data found",
                    color: AppColors.WHITE_COLOR,
                    align: Alignment.center,
                  );
      }),
    );
  }

  // ignore: non_constant_identifier_names
  Widget slider_container({SubscriptionsModel? subscriptionsModelData}) {
    return CarouselSlider(
      options: CarouselOptions(
        enlargeCenterPage: true,
        viewportFraction: 0.79,
        height: 0.5.sh,
        onPageChanged: (index, reason) {
          setState(() {
            _current = index;
            debugPrint(_current.toString());
          });
        },
      ),
      items: subscriptionsModelData!.data!.map(
        (i) {
          return Builder(
            builder: (BuildContext context) {
              return GestureDetector(
                onTap: () => log(i.toString()),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: AppColors.WHITE_COLOR,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.BLACK_COLOR.withValues(alpha: 0.1),
                            spreadRadius: 3,
                            blurRadius: 5)
                      ]),
                  child: SizedBox(
                    height: 0.4.sh,
                    child: Column(
                      children: [
                        Container(
                          height: 50.h,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.RED_COLOR,
                                AppColors.BLACK_COLOR,
                              ],
                            ),
                          ),
                          child: CustomText(
                            fontWeight: FontWeight.w500,
                            fontsize: 16,
                            text: i?.packageId ?? "",
                            color: AppColors.WHITE_COLOR,
                            align: Alignment.center,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 0.05.sw)),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: CustomText(
                            text: "\$${i?.price}",
                            fontWeight: FontWeight.bold,
                            fontsize: 24,
                            color: AppColors.RED_COLOR,
                            align: Alignment.center,
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 0.05.sw)),
                        Expanded(
                          child: SizedBox(
                            //  height: 0.3.sh,
                            child: ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 3,
                              separatorBuilder: (context, index) =>
                                  const Divider(),
                              itemBuilder: (BuildContext context, int index) {
                                return subscription_imformation();
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ).toList(),
    );
  }
}

// ignore: non_constant_identifier_names
Widget subscription_imformation() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          AssetPaths.TICK_ICON,
          color: AppColors.RED_COLOR,
          scale: 4,
        ),
        Padding(padding: EdgeInsets.only(left: 0.02.sw)),
        Expanded(
          child: CustomText(
            color: AppColors.BLACK_COLOR,
            text: AppStrings.LOREM_IPSUM__SHORT_TEXT +
                AppStrings.LOREM_IPSUM__SHORT_TEXT,
          ),
        )
      ],
    ),
  );
}
