import 'package:emmet/Modules/notifications/model/notifiation_model.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/slideable_widget/slideable_widget.dart';
import 'package:emmet/Widgets/text_widgets/rich_text_widget.dart';
import 'package:emmet/Widgets/text_widgets/text_widget.dart';
import 'package:emmet/Widgets/user_avatar/custom_avatar.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../utils/app_color.dart';
import '../Home Module/Home/model/category_list_model.dart';
import '../data/core_module/provider/core_provider.dart';
import 'data/dummy_notification_data.dart';
import 'data/notification_model.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().notificationList(NotificationsModel());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppStrings.NOTIFICATIONS,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return val.notificationState == States.loading ||
                  val.deleteNotificationStates == States.loading
              ? const Center(
                  child: CircularProgressIndicator(
                    backgroundColor: AppColors.WHITE_COLOR,
                    color: AppColors.RED_COLOR,
                  ),
                )
              : ListView.builder(
                  itemCount: val.notificationsModelData?.data?.length ?? 0,
                  itemBuilder: (_, index) {
                    print("before index" + index.toString());
                    // bool isSameDate = false;
                    // final DateTime date = dummyNoteList[index].timeStamp;
                    // if (index == 0) {
                    //   isSameDate = false;
                    // } else {
                    //   final DateTime prevDate =
                    //       dummyNoteList[index - 1].timeStamp;
                    //   isSameDate = date.isSameDate(prevDate);
                    //   // isSameDate = ;
                    // }
                    // if (index == 0 || !(isSameDate)) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                      ).r,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 12,
                            ),
                            // Padding(
                            //   padding: const EdgeInsets.only(left: 12),
                            //   child: Row(
                            //     mainAxisAlignment:
                            //         MainAxisAlignment.spaceBetween,
                            //     crossAxisAlignment: CrossAxisAlignment.center,
                            //     children: [
                            //       CustomText(
                            //         text: date.toMessageDate(),
                            //       ),
                            //       date.toMessageDate() == "Today"
                            //           ? RichTextWidget(
                            //               subText: AppStrings.MARKED_ALL,
                            //               subTextColor: AppColors.RED_COLOR,
                            //               fontSize: 13.sp,
                            //               isSubTextUnderline: true,
                            //             )
                            //           : const SizedBox()
                            //     ],
                            //   ),
                            // ),

                            notificationItem(
                                index: index,
                                context: context,
                                notificationsModelData:
                                    val.notificationsModelData!.data![index],
                                // notificationModel: dummyNoteList[index],
                                onTapRemove: () {
                                  // val.notificationsModelData!.data!
                                  //     .removeAt(index);
                                  // setState(() {});
                                  // setState(() {
                                  //   dummyNoteList.removeAt(index);
                                  // });
                                })
                          ]),
                    );
                    // } else {
                    // return Padding(
                    //   padding: const EdgeInsets.only(left: 8, right: 8).r,
                    //   child: notificationItem(
                    //       context: context,
                    //       notificationsModelData:
                    //           val.notificationsModelData!.data![index],
                    //       notificationModel: dummyNoteList[index],
                    //       onTapRemove: () {
                    //         dummyNoteList.removeAt(index);
                    //       }),
                    // );
                    // }
                  });
        }),
      ),
    );
  }

  Widget notificationItem(
      {
      // required NotificationModel notificationModel,
      NotificationsModelData? notificationsModelData,
      Function()? onTapRemove,
      int? index,
      required BuildContext context}) {
    return Consumer<CoreProvider>(builder: (context, val, _) {
      if (val.deleteNotificationStates == States.success) {
        val.initState();
        // val.notificationsModelData!.data!.removeAt(notificationsModelData);

        // Future.delayed(const Duration(milliseconds: 20)).then((value) {
        //   print("happy index" + index.toString());
        //   val.notificationsModelData!.data!.removeAt(index!);
        //   setState(() {});
        // });
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
          val.notificationsModelData!.data = null;
          await context
              .read<CoreProvider>()
              .notificationList(NotificationsModel());
        });
      }
      return val.deleteNotificationStates == States.loading
          ? const CircularProgressIndicator(
              backgroundColor: AppColors.WHITE_COLOR,
              color: AppColors.RED_COLOR,
            )
          : Padding(
              padding: const EdgeInsets.only(top: 15),
              child: CustomSlidableWidget(
                isenable: true,
                onTap: () {
                  val.deleteNotification({"id": notificationsModelData!.Id});
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.WHITE_COLOR,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    leading: const UserAvatar(radius: 20, userImage: null),
                    contentPadding: const EdgeInsets.only(
                            left: 12, right: 12, top: 10, bottom: 10)
                        .r,
                    tileColor: AppColors.WHITE_COLOR,

                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),

                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          // width: .7.sw,
                          child: CustomText(
                            text: notificationsModelData?.body ?? '',
                            // style: TextStyle(fontSize: 14.sp),
                          ),
                        ),
                        // const SizedBox(
                        //   height: 8,
                        // ),
                        // CustomText(
                        //   text: notificationsModelData?.createdAt.toString(),
                        //   fontsize: 13.sp,
                        //   color: AppColors.BLACK_COLOR,
                        //   // style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                        // ),
                      ],
                    ),
                    // subtitle: SizedBox(
                    //   width: 0.7.sw,
                    //   child: Text(
                    //     notificationModel.description,
                    //     textAlign: TextAlign.justify,
                    //     style: TextStyle(color: Colors.grey, fontSize: 11.5.sp),
                    //   ),
                    // ),
                    // onTap: () => navigateTo(context, (context) => const Example1()),
                  ),
                ),
              ),
            );
    });
  }
}

extension DateTimeExtension on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}

extension DateTimeStringExtension on DateTime {
  String toMessageDate() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (now.year == year && now.month == month && now.day == day) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${difference.inDays} days ago';
    }
  }
}
