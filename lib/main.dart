import 'dart:developer';

import 'package:emmet/firebase_options.dart';
// import 'package:emmet/services/network/dynamic_link.dart';
import 'package:emmet/services/network/firbase_phone_login.dart';
import 'package:emmet/services/network/firebase_messaging_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'Modules/Auth/bloc/provider/auth_provider.dart';
import 'Modules/Auth/bloc/repository/auth_repo.dart';
import 'Modules/data/core_module/provider/core_provider.dart';
import 'Modules/data/core_module/repository/core_repo.dart';
import 'utils/Routes/app_pages.dart';
import 'utils/app_color.dart';
import 'utils/scroll_view.dart';

void main() async {
  debugPrint("app started...");
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint("Firebase initialization...");
  // await Firebase.initializeApp(
  //   options: const FirebaseOptions( 
  //     apiKey: "AIzaSyB1xdVz96hh_jtpso3IjIxJciVi9Svn5b8",
  //     appId: "1:835569042316:android:25b3ec67d6a301cd814ca9",
  //     messagingSenderId: "835569042316",
  //     projectId: "property-home-58894",
  //     storageBucket: "property-home-58894.appspot.com",
  //   ),
  // );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await dotenv.load(fileName: ".env");
  // String? token = await FirebaseMessagingService().getToken();
  // log("MAIN.DART token... $token");
  // await DynamicLinkProvider().initDynamicLinks();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (context) => CoreProvider(CoreRepo()),
            ),
            ChangeNotifierProvider(
              create:
                  (context) => AuthProvider(
                    AuthRepo(),
                    LoginWithPhoneService.instance,

                    //  LoginWithPhoneService.instance
                  ),
            ),
          ],
          child: GetMaterialApp(
            title: "Home",
            debugShowCheckedModeBanner: false,
            // home: BottomNavigationBAr(),
            initialRoute: "/",
            getPages: AppPages.routes,
            navigatorKey: AppNavigatorKey.navigatorKey,
            theme: ThemeData(
              fontFamily: 'Roboto',
              colorScheme: ColorScheme.fromSwatch().copyWith(
                primary: AppColors.RED_COLOR,
              ),
            ),
            builder: (context, child) {
              return ScrollConfiguration(
                behavior: MyScrollBehavior(),
                child: MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: child!,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class AppNavigatorKey {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
}
