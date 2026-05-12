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
import 'package:empowered_ai/src/presentation/screens/dashboard/widgets/topic_details_card.dart';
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
                else if (ctrl.errorindashBoardfetch.value)
                  _DashFetchError(
                    onRetry: () => ctrl.fetchdashBoard(
                      courseId: selected.courseId,
                    ),
                  )
                else if (isEmpty)
                  const EmptyDashboard()
                else ...[
                  // ── 4 stat cards ──
                  LayoutBuilder(
                    builder: (context, c) {
                      final twoCols = c.maxWidth < 720;
                      final score = StatCard(
                        imagePath: '',
                        label: 'Score',
                        accent: AppColors.navy,
                        value:
                            '${ctrl.latestScore.value ?? 0}/${ctrl.totalQuestions.value ?? 0}',
                      );
                      final rank = StatCard(
                        imagePath: '',
                        label: 'Rank',
                        accent: AppColors.red,
                        value: ctrl.rank.value != null
                            ? '#${ctrl.rank.value}'
                            : '--',
                      );
                      final percentile = StatCard(
                        imagePath: '',
                        label: 'Percentile',
                        accent: AppColors.green,
                        value: ctrl.percentile.value != null
                            ? '${ctrl.percentile.value!.toStringAsFixed(1)}%'
                            : '--',
                      );
                      // Backend sends accuracy already in 0-100 range (result_page.dart
                      // displays `${result.accuracy}%` directly without multiplication).
                      // If a server ever switches to 0-1 fraction we auto-promote.
                      final acc = ctrl.accuracy.value;
                      final accPct = acc == null
                          ? null
                          : (acc <= 1 ? acc * 100 : acc);
                      final accuracy = StatCard(
                        imagePath: '',
                        label: 'Accuracy',
                        accent: AppColors.navyMid,
                        value: accPct != null
                            ? '${accPct.toStringAsFixed(0)}%'
                            : '--',
                      );
                      if (twoCols) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(child: score),
                                const SizedBox(width: 12),
                                Expanded(child: rank),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(child: percentile),
                                const SizedBox(width: 12),
                                Expanded(child: accuracy),
                              ],
                            ),
                          ],
                        );
                      }
                      return Row(
                        children: [
                          Expanded(child: score),
                          const SizedBox(width: 12),
                          Expanded(child: rank),
                          const SizedBox(width: 12),
                          Expanded(child: percentile),
                          const SizedBox(width: 12),
                          Expanded(child: accuracy),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  if (ctrl.correctAnswers.value != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Text(
                        '✓ ${ctrl.correctAnswers.value} correct out of ${ctrl.totalQuestions.value ?? 0}',
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: AppColors.gray,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  if (ctrl.recentScores.length >= 2) ...[
                    _RecentScoresChart(scores: ctrl.recentScores.toList()),
                    const SizedBox(height: 14),
                  ],
                  if (ctrl.topicDetails.isNotEmpty) ...[
                    TopicDetailsCard(
                      topics: ctrl.topicDetails.toList(),
                    ),
                    const SizedBox(height: 14),
                  ],
                  const SizedBox(height: 8),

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
                            Expanded(
                              child: AIInsightsWidget(
                                advice: ctrl.mentorAdvice.toList(),
                              ),
                            ),
                          ],
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (hasWeakAreas)
                            WeakAreasWidget(weakAreas: ctrl.dashboardweakAreas),
                          if (hasWeakAreas) const SizedBox(height: 18),
                          AIInsightsWidget(
                            advice: ctrl.mentorAdvice.toList(),
                          ),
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

/// Dashboard fetch error — surfaced when /analytics/dashboard fails.
/// HomeController.errorindashBoardfetch was previously set on failure
/// but had no UI; users got a perpetual loading spinner instead.
class _DashFetchError extends StatelessWidget {
  final VoidCallback onRetry;
  const _DashFetchError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceMuted,
              border: Border.all(color: AppColors.border, width: 1),
              borderRadius: BorderRadius.circular(AppRadii.lg),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.iconBgRed,
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: const Icon(
                    Icons.cloud_off_rounded,
                    size: 24,
                    color: AppColors.red,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Couldn\'t load your dashboard',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Check your connection and try again.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 12.5,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded, size: 15),
                  label: Text(
                    'Retry',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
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

/// Compact bar chart for recent_scores (last N exam attempts).
/// Highlights the latest bar in red, others in navy with reduced opacity.
class _RecentScoresChart extends StatelessWidget {
  final List<int> scores;
  const _RecentScoresChart({required this.scores});

  @override
  Widget build(BuildContext context) {
    final maxScore = scores.fold<int>(0, (m, s) => s > m ? s : m);
    final scale = maxScore == 0 ? 1.0 : 100.0 / maxScore;
    final latestIdx = scores.length - 1;

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RECENT SCORES',
            style: GoogleFonts.dmMono(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.4,
              color: AppColors.grayMuted,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 60,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: scores.asMap().entries.map((e) {
                final i = e.key;
                final s = e.value;
                final isLatest = i == latestIdx;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          height: (s * scale).clamp(4.0, 60.0),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: isLatest
                                  ? const [AppColors.redDark, AppColors.red]
                                  : [
                                      AppColors.navy.withValues(alpha: 0.35),
                                      AppColors.navy.withValues(alpha: 0.6),
                                    ],
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'older →',
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  color: AppColors.gray,
                ),
              ),
              Text(
                'latest',
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  color: AppColors.red,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
