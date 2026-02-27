import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/controllers/auth_controller.dart';
import 'package:questionnaire_app/core/constants/colors.dart';
import 'package:questionnaire_app/core/routes/app_routes.dart';
import 'package:questionnaire_app/core/utils/textstyles/textstyles.dart';
import 'package:questionnaire_app/core/widgets/custom_button.dart';
import 'package:questionnaire_app/core/widgets/custom_textfield_with_title.dart';
import 'package:questionnaire_app/core/widgets/vertical_spacer.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';

class SignInView extends GetView<AuthController> {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.signIn)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.loginFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const VerticalSpacer(height: 16),
                Text(
                  AppLocalizations.of(context)!.welcomeBack,
                  style: text26w600Black,
                ),
                const VerticalSpacer(height: 6),
                Text(
                  AppLocalizations.of(context)!.signInToCont,
                  style: text14w500Black.copyWith(color: kGrey),
                ),
                const VerticalSpacer(height: 30),
                CustomTextFieldWithTitle(
                  controller: controller.loginPhoneCtrl,
                  keyboardType: TextInputType.phone,
                  hintText: AppLocalizations.of(context)!.mobileNo,
                  title: "${AppLocalizations.of(context)!.enter} ${AppLocalizations.of(context)!.mobileNo}",
                  validator: controller.validatePhone,
                ),
                const VerticalSpacer(height: 16),

                // ── Password ─────────────────────────────────────────────
                Obx(
                  () => CustomTextFieldWithTitle(
                    controller: controller.loginPasswordCtrl,
                    obscureText: !controller.isLoginPasswordVisible.value,
                    title: AppLocalizations.of(context)!.password,
                    hintText: "${AppLocalizations.of(context)!.enter} ${AppLocalizations.of(context)!.password}",
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isLoginPasswordVisible.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: controller.isLoginPasswordVisible.toggle,
                    ),
                    validator: controller.validatePassword,
                  ),
                ),
                const VerticalSpacer(height: 32),

                Obx(
                  () => CustomButton(
                    btnText: AppLocalizations.of(context)!.signIn,
                    onPressed: controller.login,
                    showLoader: controller.isSignInLoading.value,
                  ),
                ),
                const VerticalSpacer(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?  "),
                    GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.signUp),
                      child: Text(
                        AppLocalizations.of(context)!.signUp,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
