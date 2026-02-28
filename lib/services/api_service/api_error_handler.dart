
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:questionnaire_app/core/utils/toasts.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';
import 'package:questionnaire_app/main.dart';
import 'package:toastification/toastification.dart';

String getErrorMessage(DioException e) {
  final context = navigatorKey.currentContext!;
  switch (e.type) {
    case DioExceptionType.sendTimeout:
      return AppLocalizations.of(context)!.sendTimeoutError;
    case DioExceptionType.receiveTimeout:
      return AppLocalizations.of(context)!.receiveTimeoutError;
    case DioExceptionType.connectionTimeout:
      return AppLocalizations.of(context)!.connectionTimeoutError;
    case DioExceptionType.badResponse:
      return AppLocalizations.of(context)!.badResponseError;
    case DioExceptionType.cancel:
      return AppLocalizations.of(context)!.requestCancelledError;
    default:
      return AppLocalizations.of(context)!.internetConnectionError;
  }
}

Future<void> handleUnauthorizedResponse(BuildContext context) async {
  showErrorToast(context, 'Unauthorized');
  // clearAppData();
  // Navigate to Login
}

bool isErrorResponse(int statusCode, Map<String, dynamic>? responseData) {
  return statusCode != 200 &&
      statusCode != 201 &&
      responseData != null &&
      responseData.containsKey('message');
}

void showErrorToast(BuildContext context, String message) {
  showToast(context, message, toastType: ToastificationType.error);
}