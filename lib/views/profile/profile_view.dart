import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire_app/controllers/profile_controller.dart';
import 'package:questionnaire_app/core/utils/date_formatter.dart';
import 'package:questionnaire_app/core/widgets/horizontal_spacer.dart';
import 'package:questionnaire_app/core/widgets/vertical_spacer.dart';
import 'package:questionnaire_app/l10n/app_localizations.dart';
import 'package:questionnaire_app/main.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text(AppLocalizations.of(context)!.profile)),
      body: Obx(
            () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : CustomScrollView(
          slivers: [
            // ── User card ───────────────────────────────────────────
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor:
                      Theme.of(context).colorScheme.primary,
                      child: Text(
                        controller.phone.value.isNotEmpty
                            ? controller.phone.value[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                            fontSize: 26,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const HorizontalSpacer(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.phone.value,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const VerticalSpacer(height: 5),
                          Text(
                            '${controller.totalCount} questionnaire(s) completed',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Section header ──────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              sliver: SliverToBoxAdapter(
                child: Text(
                  AppLocalizations.of(context)!.subHistory,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: Colors.grey.shade600),
                ),
              ),
            ),

            // ── Submissions list ────────────────────────────────────
            controller.submissions.isEmpty
                ? SliverFillRemaining(
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.noSubs,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            )
                : SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final s = controller.submissions[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.assignment_turned_in),
                        ),
                        title: Text(
                          s.questionnaireTitle,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormatter.format(s.submittedAt),
                            ),
                            Text("Latitude : ${s.latitude}"),
                            Text("Longitude : ${s.longitude}"),
                          ],
                        ),
                        trailing: Text(
                          '${s.answers.length} answered',
                          style: const TextStyle(
                              fontSize: 11, color: Colors.grey),
                        ),
                      ),
                    );
                  },
                  childCount: controller.submissions.length,
                ),
              ),
            ),
          ],
        ),
      ),

      // ── Logout button ─────────────────────────────────────────────────────
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: ElevatedButton.icon(
            onPressed: _confirmLogout,
            icon: const Icon(Icons.logout),
            label: Text(AppLocalizations.of(context)!.logout, style: TextStyle(fontSize: 16)),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: Colors.red.shade600,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void _confirmLogout() {
    Get.defaultDialog(
      title: AppLocalizations.of(navigatorKey.currentContext!)!.logout,
      middleText: AppLocalizations.of(navigatorKey.currentContext!)!.logoutWarning,
      textConfirm: AppLocalizations.of(navigatorKey.currentContext!)!.logout,
      textCancel: AppLocalizations.of(navigatorKey.currentContext!)!.cancel,
      confirmTextColor: Colors.white,
      buttonColor: Colors.red.shade600,
      onConfirm: controller.logout,
    );
  }
}
