import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/controllers/auth_controller.dart';
import 'package:questionnaire_app/core/constants/colors.dart';
import 'package:questionnaire_app/core/routes/app_routes.dart';
import 'package:questionnaire_app/core/utils/textstyles/textstyles.dart';
import 'package:questionnaire_app/core/widgets/custom_button.dart';
import 'package:questionnaire_app/core/widgets/custom_textfield_with_title.dart';
import 'package:questionnaire_app/core/widgets/vertical_spacer.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';

class SignUpView extends GetView<AuthController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.signUp)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.registerFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const VerticalSpacer(height: 16),
                Text(
                  AppLocalizations.of(context)!.createAc,
                  style: text26w600Black,
                ),
                const VerticalSpacer(height: 6),
                Text(
                  AppLocalizations.of(context)!.fillSignUpData,
                  style: text14w500Black.copyWith(color: kGrey),
                ),
                const VerticalSpacer(height: 32),
                CustomTextFieldWithTitle(
                  controller: controller.regPhoneCtrl,
                  keyboardType: TextInputType.phone,
                  hintText: AppLocalizations.of(context)!.mobileNo,
                  title: "${AppLocalizations.of(context)!.enter} ${AppLocalizations.of(context)!.mobileNo}",
                  validator: controller.validatePhone,
                ),
                const VerticalSpacer(height: 16),
                Obx(
                      () => CustomTextFieldWithTitle(
                    controller: controller.regPasswordCtrl,
                    obscureText: !controller.isRegPasswordVisible.value,
                    title: AppLocalizations.of(context)!.password,
                    hintText: "${AppLocalizations.of(context)!.enter} ${AppLocalizations.of(context)!.password}",
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isRegPasswordVisible.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: controller.isRegPasswordVisible.toggle,
                    ),
                    validator: controller.validatePassword,
                  ),
                ),
                const VerticalSpacer(height: 16),
                Obx(
                      () => CustomTextFieldWithTitle(
                    controller: controller.regConfirmCtrl,
                    obscureText: !controller.isRegConfirmVisible.value,
                    title: "${AppLocalizations.of(context)!.confirm} ${AppLocalizations.of(context)!.password}",
                    hintText: "${AppLocalizations.of(context)!.enter} ${AppLocalizations.of(context)!.confirm} ${AppLocalizations.of(context)!.password}",
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isRegConfirmVisible.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: controller.isRegConfirmVisible.toggle,
                    ),
                    validator: controller.validateConfirmPassword,
                  ),
                ),
                const VerticalSpacer(height: 32),
                Obx(
                  () =>  CustomButton(
                    btnText: AppLocalizations.of(context)!.signUp,
                    onPressed: controller.register,
                    showLoader: controller.isSignUpLoading.value,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
