import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';
import 'package:toastification/toastification.dart';

import 'core/constants/miscellaneous.dart';
import 'core/di/bindings.dart';
import 'core/routes/app_pages.dart';
import 'core/utils/responsive_manager.dart';
import 'data/local/local_db_helper.dart';
import 'l10n/app_localizations.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefUtils().init();
  await DBHelper.instance.initDB();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    ResponsiveManager.init(context);
    return ToastificationWrapper(
      config: const ToastificationConfig(
        animationDuration: kToastAnimationDuration,
      ),
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        // Use builder only if you need to use library outside ScreenUtilInit context
        builder: (_ , child) {
          return GetMaterialApp(
            getPages: AppPages.routes,
            initialRoute: AppPages.initial,
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            title: 'First Method',
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            locale: const Locale('en'),
            initialBinding: AppBindings(),
            home: child,
          );
        },
        // child: const HomePage(title: 'First Method'),
      ),
    );
  }
}