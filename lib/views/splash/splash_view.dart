import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/controllers/splash_controller.dart';
import 'package:questionnaire_app/core/utils/textstyles/textstyles.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';

class SplashView extends StatelessWidget {
   SplashView({super.key});

  final splashController = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context)!.appName,
          style: text26w600Black,
        ),
      ),
    );
  }
}
