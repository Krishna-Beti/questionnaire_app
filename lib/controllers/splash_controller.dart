import 'package:get/get.dart';
import 'package:questionnaire_app/core/routes/app_routes.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    Future.delayed(Duration(seconds: 2), () {

      bool isUserLoggedIn = PrefUtils().getIsUserLoggedIn();
      if(isUserLoggedIn) {
        Get.offAllNamed(AppRoutes.home);
      }
      else {
        Get.offAllNamed(AppRoutes.signIn);
      }

    },);
  }

}