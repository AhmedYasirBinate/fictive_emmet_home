// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:emmet/Modules/Home%20Module/Groups/widget/group_list_card.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/Widgets/toast_dialogs_sheet/toast.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:emmet/utils/assets_paths.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../utils/app_color.dart';
import '../models/my_group_model.dart';

///Share to Groups Screen
class ShareToGroupsScreen extends StatefulWidget {
  const ShareToGroupsScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<ShareToGroupsScreen> createState() => _ShareToGroupsScreenState();
}

class _ShareToGroupsScreenState extends State<ShareToGroupsScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myGroupList(MyGroupModel());
    });
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000)).then((value) {
      context.read<CoreProvider>().myGroupList(MyGroupModel());
    });

    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    // TODO: implement initState
    print(context.read<CoreProvider>().propertyId);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myGroupList(MyGroupModel());
    });
    super.initState();
  }

  // final groups = [
  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppStrings.SHARE_TO_GROUP,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          if (val.shareVideostate == States.success) {
            val.initState();

            Future.delayed(const Duration(milliseconds: 50)).then((value) {
              // Get.back();
              // Get.toNamed(
              //   Paths.SPECIFIC_GROUP_SCREEN_ROUTE,
              //   arguments: [
              //     AppStrings.groupnameList[index],
              //     val.myGroupsModelData?.data?[index]
              //   ]
              // );
            });
            val.initState();
          }
          return SmartRefresher(
            enablePullDown: true,
            enablePullUp: false,
            controller: _refreshController,
            onRefresh: _onRefresh,
            primary: false,
            onLoading: _onLoading,
            header: const WaterDropMaterialHeader(
              backgroundColor: AppColors.RED_COLOR,
              color: AppColors.WHITE_COLOR,
            ),
            child: val.shareVideostate == States.loading
                ? const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          backgroundColor: AppColors.WHITE_COLOR,
                          color: AppColors.RED_COLOR,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) {
                      return GroupCard(
                        isShare: true,

                        groupName: val.myGroupsModelData?.data?[index]
                                ?.categoryId?.name ??
                            "",
                        imagePath: dotenv.get("IMAGE_URL") +
                            val.myGroupsModelData!.data![index]!.groupImage!,
                        // imagePath: AppStrings.userimageList[index],
                        // name: AppStrings.clientnameList[index],
                        isLoading: val.shareVideostate == States.loading
                            ? true
                            : false,
                        onShareNowTap: () {
                          val.shareVideo({
                            "group_id": val.myGroupsModelData?.data?[index]?.Id,
                            "property_id": val.propertyId
                          });

                          // Toast_Message(toastmsg: "");
                        },
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        height: 15,
                      );
                    },
                    itemCount: val.myGroupsModelData?.data?.length ?? 0),
          );
        }),
      ),
    );
  }
}
