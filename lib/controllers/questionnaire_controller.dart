import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/core/exception_handlers/app_exceptions.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';
import 'package:questionnaire_app/core/utils/toasts.dart';
import 'package:questionnaire_app/services/api_service/api_error_handler.dart';
import 'package:questionnaire_app/services/api_service/api_service.dart';
import 'package:questionnaire_app/services/local_service/local_storage_service.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';
import 'package:questionnaire_app/main.dart';
import 'package:questionnaire_app/models/questions_model.dart';
import 'package:questionnaire_app/models/submission_model.dart';
import '../models/questionnaires_category_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class QuestionnaireController extends GetxController {

  final LocalStorageService _storage = Get.find<LocalStorageService>();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = "".obs;

  final RxList<QuestionsModel> questions = <QuestionsModel>[].obs;

  Future<void> fetchQuestions(QuestionnairesCategoryModel model) async {
    try {
      isLoading.value = true;
      errorMessage.value = "";
      questions.clear();

      List<QuestionsModel> response;

      if (model.categoryType == "gk") {
        response = await ApiService().networkService().getGkQuestions();
      } else {
        response = await ApiService().networkService().getMathsQuestions();
      }

      questions.assignAll(response);
    }
    on DioException catch (e) {
      final customException = e.error as CustomException;
      errorMessage.value = customException.message;
    }
    catch (e) {
      errorMessage.value =
          AppLocalizations.of(navigatorKey.currentContext!)!
              .somethingWentWrongError;
    }
    finally {
      isLoading.value = false;
    }
  }


  /// Answer Selection
  final RxMap<int, int> selectedAnswers = <int, int>{}.obs;
  final isSubmitting = false.obs;
  int get totalQuestions => questions.length;
  bool get allAnswered => selectedAnswers.length == totalQuestions;

  void selectAnswer(int questionIndex, int optionIndex) {
    selectedAnswers[questionIndex] = optionIndex;
  }

  Future<void> submit(QuestionnairesCategoryModel model) async {
    if (!allAnswered) {
      showErrorToast(
        navigatorKey.currentContext!,
        'Please answer all $totalQuestions questions before submitting.',
      );
      return;
    }

    isSubmitting.value = true;

    try {
      /// 🔥 Get Location First
      final position = await _getUserLocation();

      if (position == null) {
        isSubmitting.value = false;
        return;
      }

      final latitude = position.latitude;
      final longitude = position.longitude;

      final submission = SubmissionModel(
        userId: PrefUtils().getUserId(),
        questionnaireId: model.qId,
        questionnaireTitle: model.qTitle,
        answers: Map<int, int>.from(selectedAnswers),
        latitude: latitude,
        longitude: longitude,
        submittedAt: DateTime.now().toIso8601String(),
      );

      final data = await _storage.checkAlreadySubmitted(submission: submission);
      if(data.isEmpty) {
        await _storage.saveSubmission(submission);
        Get.back();
        showToast(
          navigatorKey.currentContext!,
          "Your responses have been saved successfully.",
        );
      }
      else {
        showErrorToast(
          navigatorKey.currentContext!,
          "Your already have submitted this questionnaire.",
        );
      }
    } catch (e) {
      showErrorToast(
        navigatorKey.currentContext!,
        AppLocalizations.of(navigatorKey.currentContext!)!
            .somethingWentWrongError,
      );
    } finally {
      isSubmitting.value = false;
    }
  }


  Future<Position?> _getUserLocation() async {
    // STEP 1: Check Permission Status
    var permissionStatus = await Permission.location.status;

    if (permissionStatus.isDenied) {
      permissionStatus = await Permission.location.request();
    }

    // STEP 2: If Permanently Denied → Show Custom Dialog
    if (permissionStatus.isPermanentlyDenied) {
      await Get.dialog(
        AlertDialog(
          title: const Text("Location Permission Required"),
          content: const Text(
              "Location permission is permanently denied. Please enable it from app settings."),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                await openAppSettings();
                Get.back();
              },
              child: const Text("Open Settings"),
            ),
          ],
        ),
        barrierDismissible: false,
      );

      return null;
    }

    if (!permissionStatus.isGranted) {
      return null;
    }

    // STEP 3: Check Location Service (GPS) Enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      await Get.dialog(
        AlertDialog(
          title: const Text("Enable Location"),
          content: const Text(
              "Location services are disabled. Please enable GPS to continue."),
          actions: [
            ElevatedButton(
              onPressed: () async {
                await Geolocator.openLocationSettings();
                Get.back();
              },
              child: const Text("Enable"),
            ),
          ],
        ),
        barrierDismissible: false,
      );

      return null;
    }

    /// STEP 4: Get Current Position
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

}
