import 'package:get/get.dart';
import 'package:questionnaire_app/core/routes/app_routes.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';
import 'package:questionnaire_app/services/local_service/local_storage_service.dart';
import 'package:questionnaire_app/models/submission_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {

  final LocalStorageService _storage = Get.find<LocalStorageService>();

  final phone = ''.obs;
  final submissions = <SubmissionModel>[].obs;
  final isLoading = false.obs;

  int get totalCount => submissions.length;

  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    isLoading.value = true;
    try {
      phone.value = PrefUtils().getUserMobileNo();
      final list = await _storage.getAllSubmissions();
      submissions.assignAll(list);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(AppRoutes.signIn);
  }
}
