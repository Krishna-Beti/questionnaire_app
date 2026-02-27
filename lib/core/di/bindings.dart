import 'package:get/get.dart';
import 'package:questionnaire_app/controllers/auth_controller.dart';
import 'package:questionnaire_app/controllers/home_controller.dart';
import 'package:questionnaire_app/controllers/profile_controller.dart';
import 'package:questionnaire_app/controllers/questionnaire_controller.dart';
import 'package:questionnaire_app/data/local/local_storage_service.dart';


/// Runs once at app startup via [GetMaterialApp.initialBinding].
/// Registers permanent, app-wide services.
class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<LocalStorageService>(LocalStorageService(), permanent: true);
  }
}

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}

class QuestionnaireBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuestionnaireController>(() => QuestionnaireController());
  }
}

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
