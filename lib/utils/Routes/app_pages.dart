import 'package:emmet/Modules/Auth/Pre%20Login/view/pre_login.dart';
import 'package:emmet/Modules/Auth/Role/role_screen.dart';
import 'package:emmet/Modules/Auth/Splash%20Screen/splash_screen.dart';
import 'package:emmet/Modules/Auth/Verification/view/otp_verification_screen.dart';
import 'package:emmet/Modules/Auth/login/views/login.dart';
import 'package:emmet/Modules/Clients/view/client_profile_screen.dart';
import 'package:emmet/Modules/Clients/view/my_clients_screen.dart';
import 'package:emmet/Modules/Clients/view/share_to_client.dart';
import 'package:emmet/Modules/Content/view/content_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/add_new_member_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/group_list_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/group_members_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/share_to_groups_screen.dart';
import 'package:emmet/Modules/Home%20Module/Home/view/filter_search_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/create_group_screen.dart';
import 'package:emmet/Modules/Home%20Module/Groups/view/specific_group_screen.dart';
import 'package:emmet/Modules/Home%20Module/widget/bottom_navigation_bar.dart';
import 'package:emmet/Modules/Profile/view/create_profile.dart';
import 'package:emmet/Modules/Subscription/view/subscription_screen.dart';
import 'package:emmet/Modules/notifications/notification_screen.dart';
import 'package:emmet/utils/Routes/app_routes.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Paths.SPLASH_SCREEN_ROUTE,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: Paths.PRE_LOGIN_SCREEN_ROUTE,
      page: () => const PreLogin(),
    ),
    GetPage(
      name: Paths.LOGIN_SCREEN_ROUTE,
      page: () => LogIn(),
    ),
    GetPage(
      name: Paths.OTP_VERIFICATION_SCREEN_ROUTE,
      page: () => OTPVerification(),
    ),
    GetPage(
      name: Paths.ROLE_SCREEN_ROUTE,
      page: () => const RoleScreen(),
    ),
    GetPage(
      name: Paths.CREATE_PROFILE_USER_SCREEN_ROUTE,
      page: () => CreateProfile(),
    ),
    GetPage(
      name: Paths.BOTTOM_NAVIGATION_BAR_SCREEN_ROUTE,
      page: () => BottomNavigationBAr(),
    ),
    GetPage(
      name: Paths.CONTENT_SCREEN_ROUTE,
      page: () => const ContentScreen(),
    ),
    GetPage(
      name: Paths.SUBSCRIPTION_SCREEN_ROUTE,
      page: () => const SubscriptionScreen(),
    ),
    GetPage(
      name: Paths.FILTER_SEARCH_SCREEN_ROUTE,
      page: () => FilterSearchScreen(),
    ),
    GetPage(
      name: Paths.SPECIFIC_GROUP_SCREEN_ROUTE,
      page: () => SpecificGroupScreen(),
    ),
    GetPage(
      name: Paths.SPECIFIC_GROUP_SCREEN_CLIENT_ROUTE,
      page: () => SpecificGroupScreenClient(),
    ),
    GetPage(
      name: Paths.CREATE_GROUP_SCREEN_ROUTE,
      page: () => const CreateGroup(),
    ),
      GetPage(
      name: Paths.NOTIFICATION_SCREEN_ROUTE,
      page: () => const NotificationScreen(),
    ),
      GetPage(
      name: Paths.SHARE_TO_GROUP_SCREEN_ROUTE,
      page: () => ShareToGroupsScreen(),
    ),
      GetPage(
      name: Paths.SHARE_TO_CLIENT_SCREEN_ROUTE,
      page: () => ShareToClientScreen(),
    ),
      GetPage(
      name: Paths.ADD_NEW_MEMBER_SCREEN_ROUTE,
      page: () => AddNewMembersScreen(),
    ),
      GetPage(
      name: Paths.GROUP_MEMBER_SCREEN_ROUTE,
      page: () => GroupMembersScreen(),
    ),
      GetPage(
      name: Paths.GROUP_SCREEN_ROUTE,
      page: () => const GroupScreenClient(),
    ),
      GetPage(
      name: Paths.MY_CLIENTS_SCREEN_ROUTE,
      page: () => MyClientsScreen(),
    ),
      GetPage(
      name: Paths.VIEW_CLIENT_PROFILE_SCREEN_ROUTE,
      page: () => ClientProfileScreen(),
    ),
  ];
}
