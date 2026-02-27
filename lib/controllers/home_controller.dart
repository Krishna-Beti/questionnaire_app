import 'package:get/get.dart';
import 'package:questionnaire_app/core/routes/app_routes.dart';
import 'package:questionnaire_app/models/questionnaires_category_model.dart';

class HomeController extends GetxController {

  /// Static Data for Questionnaires
  List<QuestionnairesCategoryModel> categories = [
    QuestionnairesCategoryModel(
        qId: "qu_2",
        qTitle: "GK Questionnaire",
        qDescription: "These are some question related to maths to improve your ability in logical reasoning",
        categoryType: "gk"
    ),
    QuestionnairesCategoryModel(
      qId: "qu_1",
      qTitle: "Maths Questionnaire",
      qDescription: "These are some question related to maths to improve your ability in logical reasoning",
      categoryType: "maths"
    ),
  ];


  /// Questionnaire screen navigation along with the category selected
  void navigateToQuestionnaireScreen(QuestionnairesCategoryModel questionnaireModel) {
    Get.toNamed(AppRoutes.questionnaire, arguments: questionnaireModel);
  }

}