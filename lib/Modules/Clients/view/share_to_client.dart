// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:emmet/Modules/Home%20Module/Groups/widget/group_list_card.dart';
import 'package:emmet/Modules/data/core_module/provider/core_provider.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../utils/app_color.dart';
import '../../Home Module/Groups/models/my_clients_model.dart';

///Share To Client
class ShareToClientScreen extends StatefulWidget {
  const ShareToClientScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<ShareToClientScreen> createState() => _ShareToClientScreenState();
}

class _ShareToClientScreenState extends State<ShareToClientScreen> {
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myClientList(MyClientsModel());
    });
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000))
        .then((value) async {
      await context.read<CoreProvider>().myClientList(MyClientsModel());
    });

    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  // final clients = [
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myClientList(MyClientsModel());
    });
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppStrings.SHARE_TO_CLIENT,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return val.clientListState == States.loading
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
              : SmartRefresher(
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
                              isCLient: true,
                              imagePath:
                                  val.myClientsData?.data?[index]?.userImage,
                              name:
                                  "${val.myClientsData?.data?[index]?.firstName ?? ""} ${val.myClientsData?.data?[index]?.lastName ?? ""}",
                              onShareNowTap: () {
                                val.shareVideo({
                                  "user_id":
                                      val.myClientsData?.data?[index]?.Id,
                                  "property_id": val.propertyId
                                });
                              },
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(
                              height: 15,
                            );
                          },
                          itemCount: val.myClientsData?.data?.length ?? 0),
                );
        }),
      ),
    );
  }
}
