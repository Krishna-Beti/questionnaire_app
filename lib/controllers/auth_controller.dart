import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/core/routes/app_routes.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';
import 'package:questionnaire_app/core/utils/toasts.dart';
import 'package:questionnaire_app/services/api_service/api_error_handler.dart';
import 'package:questionnaire_app/services/local_service/local_storage_service.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';
import 'package:questionnaire_app/main.dart';
import 'package:questionnaire_app/models/user_model.dart';
import 'package:sqflite/sqflite.dart';

class AuthController extends GetxController {

  final LocalStorageService _storage = Get.find<LocalStorageService>();

  // ── Form keys ──────────────────────────────────────────────────────────────
  final registerFormKey = GlobalKey<FormState>();
  final loginFormKey = GlobalKey<FormState>();

  // ── Register text controllers ──────────────────────────────────────────────
  final regPhoneCtrl = TextEditingController();
  final regPasswordCtrl = TextEditingController();
  final regConfirmCtrl = TextEditingController();

  // ── Login text controllers ─────────────────────────────────────────────────
  final loginPhoneCtrl = TextEditingController();
  final loginPasswordCtrl = TextEditingController();

  // ── Observable UI state ────────────────────────────────────────────────────
  final isRegPasswordVisible = false.obs;
  final isRegConfirmVisible = false.obs;
  final isLoginPasswordVisible = false.obs;

  // ── Validators ─────────────────────────────────────────────────────────────
  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Phone is required';
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'Phone must contain digits only';
    }
    if (value.trim().length < 10) return 'Minimum 10 digits required';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Minimum 6 characters required';
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != regPasswordCtrl.text) return 'Passwords do not match';
    return null;
  }


  RxBool isSignUpLoading = false.obs;
  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;
    if(regPasswordCtrl.text.trim() != regConfirmCtrl.text.trim()) {
      showErrorToast(navigatorKey.currentContext!, "Both passwords are not same.");
      return;
    }
    isSignUpLoading = true.obs;
    try {
      UserModel userModel = UserModel(
          mobileNumber: regPhoneCtrl.text.trim(),
          password: regPasswordCtrl.text.trim(),
          createdAt: DateTime.now().toIso8601String()
      );
      var data = await _storage.addUser(userModel);
      clearAllFields();
      showToast(navigatorKey.currentContext!, 'Your account has been created. Please login.');
      Get.offAllNamed(AppRoutes.signIn);
    }
    catch (e) {
      final errorString = e.toString();

      if (errorString.contains('UNIQUE constraint failed')) {
        showErrorToast(
          navigatorKey.currentContext!,
          "User already exists with this phone number.",
        );
      } else {
        showErrorToast(
          navigatorKey.currentContext!,
          AppLocalizations.of(navigatorKey.currentContext!)!.somethingWentWrongError,
        );
      }
    }
    finally {
      isSignUpLoading = false.obs;
    }
  }

  RxBool isSignInLoading = false.obs;
  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;
    isSignInLoading = true.obs;
    try {
      final data = await _storage.checkUserExists(
        mobileNumber: loginPhoneCtrl.text.trim(),
        password: loginPasswordCtrl.text.trim()
      );
      if(data.isNotEmpty) {
        PrefUtils().saveIsUserLoggedIn(true);
        PrefUtils().saveUserId(data[0]['user_id']);
        PrefUtils().saveUserMobileNo(data[0]['phone'].toString());
        clearAllFields();
        Get.offAllNamed(AppRoutes.home);
      }
      else {
        showErrorToast(navigatorKey.currentContext!, "No User Found with these credentials");
      }
    }
    catch(e) {
      showErrorToast(navigatorKey.currentContext!, "Something went wrong");
    }
    finally {
      isSignInLoading = false.obs;
    }
  }

  void clearAllFields() {
    regPhoneCtrl.clear();
    regPasswordCtrl.clear();
    regConfirmCtrl.clear();
    loginPhoneCtrl.clear();
    loginPasswordCtrl.clear();

    registerFormKey.currentState?.reset();
    loginFormKey.currentState?.reset();
  }

}
