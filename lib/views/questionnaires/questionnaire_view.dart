import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/controllers/questionnaire_controller.dart';
import 'package:questionnaire_app/core/widgets/custom_button.dart';
import 'package:questionnaire_app/core/widgets/horizontal_spacer.dart';
import 'package:questionnaire_app/core/widgets/loader_widget.dart';
import 'package:questionnaire_app/core/widgets/no_data_widget.dart';
import 'package:questionnaire_app/core/widgets/vertical_spacer.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';
import 'package:questionnaire_app/models/questionnaires_category_model.dart';

class QuestionnaireView extends StatefulWidget {
  const QuestionnaireView({super.key});

  @override
  State<QuestionnaireView> createState() => _QuestionnaireViewState();
}

class _QuestionnaireViewState extends State<QuestionnaireView> {

  QuestionnairesCategoryModel model = Get.arguments;
  final controller = Get.find<QuestionnaireController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getData();
    },);
  }

  getData() {
    final controller = Get.find<QuestionnaireController>();
    controller.fetchQuestions(model);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(model.qTitle),
      ),
      body: Obx(
        () => controller.isLoading.value ? LoaderWidget() :
            controller.errorMessage.value.isNotEmpty ?
            NoDataWidget(
              text: controller.errorMessage.value,
              buttonText: "Retry",
              onPressed: getData,
            ) :
        controller.questions.isEmpty ?
        NoDataWidget(onPressed: getData,) :
        Column(
          children: [

            // ── Questions list ──────────────────────────────────────────────
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                itemCount: controller.questions.length,
                itemBuilder: (context, qIndex) {
                  final question = controller.questions[qIndex];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Question text
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 13,
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .primaryContainer,
                                  child: Text(
                                    '${qIndex + 1}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimaryContainer,
                                    ),
                                  ),
                                ),
                                const HorizontalSpacer(width: 10),
                                Expanded(
                                  child: Text(
                                    question.title ?? "",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const VerticalSpacer(height: 10),

                            // Options (RadioListTile)
                            Obx(() {
                              final selected =
                              controller.selectedAnswers[qIndex];
                              return Column(
                                children: question.options!
                                    .asMap()
                                    .entries
                                    .map(
                                      (entry) => RadioListTile<int>(
                                    value: entry.key,
                                    groupValue: selected,
                                    title: Text(entry.value),
                                    onChanged: (val) {
                                      if (val != null) {
                                        controller.selectAnswer(
                                            qIndex, val);
                                      }
                                    },
                                    contentPadding: EdgeInsets.zero,
                                    dense: true,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                )
                                    .toList(),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Obx(
                    () => CustomButton(
                      onPressed: controller.isSubmitting.value ? null : () {
                        controller.submit(model);
                      },
                      showLoader: controller.isSubmitting.value,
                      btnText: AppLocalizations.of(context)!.submit,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

