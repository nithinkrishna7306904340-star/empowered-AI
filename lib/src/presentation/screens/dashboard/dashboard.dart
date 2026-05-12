// Dashboard screen — V6 post-login layout.
//
// Header eyebrow + course dropdown, 3 stat cards (Score / Rank / Percentile),
// a preparation-mode pill, and a 2-column responsive section for
// Weak Areas + AI Insights. All state comes from HomeController.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/screens/dashboard/widgets/ai_insect.dart';
import 'package:empowered_ai/src/presentation/screens/dashboard/widgets/empty_dashboard.dart';
import 'package:empowered_ai/src/presentation/screens/dashboard/widgets/stat_card.dart';
import 'package:empowered_ai/src/presentation/screens/dashboard/widgets/weak_area_card.dart';
import 'package:empowered_ai/src/presentation/widgets/dropdown_selector.dart';
import 'package:empowered_ai/src/presentation/widgets/nocourse.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();

    return Obx(() {
      final selected = ctrl.selectedCourse.value;
      if (selected == null) return const NoCoursesWidget();
      final isEmpty = ctrl.recentScores.isEmpty;

      return Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                // ── Header: eyebrow + course dropdown ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'LAST TEST PERFORMANCE',
                            style: GoogleFonts.dmMono(
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                              letterSpacing: 2,
                              color: AppColors.grayMuted,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Your snapshot',
                            style: GoogleFonts.playfairDisplay(
                              fontWeight: FontWeight.w900,
                              fontSize: 24,
                              color: AppColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    DropdownSelector(
                      value: selected.title,
                      items: ctrl.enrolledCourses
                          .map((e) => e.title)
                          .toList(),
                      onChanged: (val) {
                        final course = ctrl.enrolledCourses.firstWhere(
                          (e) => e.title == val,
                        );
                        ctrl.changeCourse(course);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                if (ctrl.dashboardLoading.value)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: CircularProgressIndicator(
                        color: AppColors.navyDark,
                      ),
                    ),
                  )
                else if (isEmpty)
                  const EmptyDashboard()
                else ...[
                  // ── 3 stat cards ──
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          imagePath: '',
                          label: 'Score',
                          accent: AppColors.navy,
                          value:
                              '${ctrl.latestScore.value ?? 0}/${ctrl.totalQuestions.value ?? 0}',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          imagePath: '',
                          label: 'Rank',
                          accent: AppColors.red,
                          value: ctrl.rank.value?.toString() ?? '--',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          imagePath: '',
                          label: 'Percentile',
                          accent: AppColors.green,
                          value: ctrl.percentile.value != null
                              ? '${ctrl.percentile.value!.toStringAsFixed(1)}%'
                              : '--',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // ── Preparation mode badge ──
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.iconBgNavy,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      border: Border.all(
                        color: AppColors.navy.withValues(alpha: 0.18),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      '🎓 ${selected.title} Preparation Mode',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),

                  // ── Responsive: Weak Areas + AI Insights ──
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final hasWeakAreas = ctrl.dashboardweakAreas.isNotEmpty;
                      final horizontal = constraints.maxWidth > 900;

                      if (horizontal) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (hasWeakAreas)
                              Expanded(
                                child: WeakAreasWidget(
                                  weakAreas: ctrl.dashboardweakAreas,
                                ),
                              ),
                            if (hasWeakAreas) const SizedBox(width: 18),
                            const Expanded(child: AIInsightsWidget()),
                          ],
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (hasWeakAreas)
                            WeakAreasWidget(weakAreas: ctrl.dashboardweakAreas),
                          if (hasWeakAreas) const SizedBox(height: 18),
                          const AIInsightsWidget(),
                        ],
                      );
                    },
                  ),
                ],
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      );
    });
  }
}
