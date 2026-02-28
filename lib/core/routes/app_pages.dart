import 'package:get/get.dart';
import 'package:questionnaire_app/views/auth/sign_in/sign_in_view.dart';
import 'package:questionnaire_app/views/auth/sign_up/sign_up_view.dart';
import 'package:questionnaire_app/views/home/home_view.dart';
import 'package:questionnaire_app/views/profile/profile_view.dart';
import 'package:questionnaire_app/views/questionnaires/questionnaire_view.dart';
import 'package:questionnaire_app/views/splash/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  // Prevent instantiation.
  AppPages._();

  /// The very first route loaded by GetMaterialApp's initialRoute.
  static const initial = AppRoutes.splash;

  static final routes = [
    // ── Splash ─────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashView(),
      transition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 400),
    ),

    // ── Login ───────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.signIn,
      page: () => const SignInView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // ── Register ────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.signUp,
      page: () => const SignUpView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // ── Home ─────────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 350),
    ),

    // ── Questionnaire ────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.questionnaire,
      page: () => const QuestionnaireView(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
    ),

    // ── Profile ──────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}
