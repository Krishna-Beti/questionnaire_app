import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';
import 'package:questionnaire_app/services/local_service/local_db_helper.dart';
import 'package:questionnaire_app/services/local_service/local_storage_service.dart';
import 'package:toastification/toastification.dart';
import 'controllers/auth_controller.dart';
import 'controllers/home_controller.dart';
import 'controllers/profile_controller.dart';
import 'controllers/questionnaire_controller.dart';
import 'core/constants/miscellaneous.dart';
import 'core/routes/app_pages.dart';
import 'core/utils/responsive_manager.dart';
import 'l10n/app_localizations.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefUtils().init();
  await DBHelper.instance.initDB();
  Get.put(LocalStorageService(), permanent: true);
  Get.lazyPut(() => AuthController(), fenix: true);
  Get.lazyPut(() => HomeController(), fenix: true);
  Get.lazyPut(() => QuestionnaireController(), fenix: true);
  Get.lazyPut(() => ProfileController(), fenix: true);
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
            home: child,
          );
        },
      ),
    );
  }
}