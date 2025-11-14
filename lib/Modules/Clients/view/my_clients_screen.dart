// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:emmet/Modules/Clients/widget/my_client_card.dart';
import 'package:emmet/Widgets/logo_and_backgrounds/background.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:emmet/utils/app_constant.dart';
import 'package:emmet/utils/app_padding.dart';
import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:emmet/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/text_widgets/text_widget.dart';
import '../../../utils/app_color.dart';
import '../../Home Module/Groups/models/my_clients_model.dart';
import '../../data/core_module/provider/core_provider.dart';

///My Clients Screen
class MyClientsScreen extends StatefulWidget {
  const MyClientsScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<MyClientsScreen> createState() => _MyClientsScreenState();
}

class _MyClientsScreenState extends State<MyClientsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<CoreProvider>().myClientList(MyClientsModel());
    });
    super.initState();
  }

  // final clients = [
  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      leading: AssetPaths.BACK_ICON,
      onclickLead: () {
        Get.back();
      },
      title: AppStrings.MY_CLIENTS,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: screeen_padding.screenPadding),
        child: Consumer<CoreProvider>(builder: (context, val, _) {
          return val.clientListState == States.loading
              ? const Center(
                  child: CircularProgressIndicator(
                    backgroundColor: AppColors.WHITE_COLOR,
                    color: AppColors.RED_COLOR,
                  ),
                )
              : val.myClientsData == null
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: "No Clients found",
                          color: AppColors.BLACK_COLOR.withOpacity(0.5),
                        ),
                      ],
                    )
                  : ListView.separated(
                      itemBuilder: (context, index) {
                        return MyClientCard(
                          imagepath: val.myClientsData?.data?[index]?.userImage,
                          name:
                              "${val.myClientsData?.data?[index]?.firstName ?? ""} ${val.myClientsData?.data?[index]?.lastName ?? ""}",
                          onTap: () {
                            Get.toNamed(Paths.VIEW_CLIENT_PROFILE_SCREEN_ROUTE,
                                arguments: [
                                  index,
                                  val.myClientsData!.data![index]
                                ]);
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          height: 15,
                        );
                      },
                      itemCount: val.myClientsData?.data?.length ?? 0);
        }),
      ),
    );
  }
}
