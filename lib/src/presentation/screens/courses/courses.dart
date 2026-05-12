// Courses screen — V6 layout.
//
// Renders the "Course Catalog" section exactly like the V6 design:
//   • header (banner.dart)
//   • horizontally scrolling filter pills (uses ctrl.filters / ctrl.changeFilter)
//   • flagship row (2-col on desktop/tablet, stacked on mobile) for
//     `course.isFlagship == true`
//   • regular course grid (3-col desktop / 2-col tablet / 1-col mobile)
//     for the remaining courses
//
// Backend wiring is untouched: HomeController owns filteredCourses/filters,
// CourseDetailScreen handles enrollment & payment.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/screens/course_view/course_view.dart';
import 'package:empowered_ai/src/presentation/screens/courses/widgets/banner.dart';
import 'package:empowered_ai/src/presentation/screens/courses/widgets/course_card.dart';
import 'package:empowered_ai/src/presentation/screens/courses/widgets/flagship.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class Courses extends StatelessWidget {
  Courses({super.key});

  final HomeController ctrl = Get.find<HomeController>();

  static bool _isMobile(double w) => w < 600;
  static bool _isTablet(double w) => w >= 600 && w < 1024;

  static double _horizontalPadding(double w) {
    if (_isMobile(w)) return 12;
    if (_isTablet(w)) return 20;
    return 24;
  }

  static double _gap(double w) => _isMobile(w) ? 14 : 18;

  // V6 regular course grid: 3 cols desktop, 2 cols tablet, 1 col mobile.
  static int _regularCols(double w) {
    if (_isMobile(w)) return 1;
    if (_isTablet(w)) return 2;
    return 3;
  }

  // V6 flagship row: 2 cols when there's horizontal room, otherwise stack.
  static int _flagshipCols(double w) => w < 900 ? 1 : 2;

  // Approximate card heights so the grid hugs content; values mirror what
  // V6 renders given the same content density. Mobile uses a ListView and
  // does not consult these (cards auto-size to content there).
  static double _flagshipHeight(double w) => 320;
  static double _regularHeight(double w) => 280;

  void _openDetail(CourseModel course) {
    Get.to(() => CourseDetailScreen(courseId: course.id));
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (ctrl.courseLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.navyDark),
        );
      }

      if (ctrl.errorinCoursefetch.value) {
        return _FetchErrorState(
          icon: Icons.cloud_off_rounded,
          title: 'Couldn\'t load courses',
          subtitle:
              'Check your connection or try again. The catalog should appear in a moment.',
          onRetry: ctrl.fetchCourses,
        );
      }

      final courses = ctrl.filteredCourses;
      final flagships = courses.where((c) => c.isFlagship).toList();
      final regulars = courses.where((c) => !c.isFlagship).toList();

      return LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final isMobile = _isMobile(width);
          final gap = _gap(width);
          final hPad = _horizontalPadding(width);

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const CourseHeader(),
                SizedBox(height: isMobile ? 4 : 8),
                _FilterBar(ctrl: ctrl, hPad: hPad),
                SizedBox(height: isMobile ? 18 : 28),

                // ── Flagship row ──
                if (flagships.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: _flagshipCols(width) == 1
                        ? Column(
                            children: [
                              for (var i = 0; i < flagships.length; i++) ...[
                                if (i > 0) SizedBox(height: gap),
                                FlagshipCard(
                                  course: flagships[i],
                                  onEnroll: () => _openDetail(flagships[i]),
                                ),
                              ],
                            ],
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemCount: flagships.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: _flagshipCols(width),
                                  crossAxisSpacing: gap,
                                  mainAxisSpacing: gap,
                                  mainAxisExtent: _flagshipHeight(width),
                                ),
                            itemBuilder: (_, i) {
                              final c = flagships[i];
                              return FlagshipCard(
                                course: c,
                                onEnroll: () => _openDetail(c),
                              );
                            },
                          ),
                  ),

                if (flagships.isNotEmpty && regulars.isNotEmpty)
                  SizedBox(height: isMobile ? 18 : 24),

                // ── Regular course grid ──
                if (regulars.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: isMobile
                        ? ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: regulars.length,
                            padding: EdgeInsets.zero,
                            separatorBuilder: (_, _) => SizedBox(height: gap),
                            itemBuilder: (_, i) {
                              final c = regulars[i];
                              return Coursecard(
                                course: c,
                                onEnroll: () => _openDetail(c),
                              );
                            },
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemCount: regulars.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: _regularCols(width),
                                  crossAxisSpacing: gap,
                                  mainAxisSpacing: gap,
                                  mainAxisExtent: _regularHeight(width),
                                ),
                            itemBuilder: (_, i) {
                              final c = regulars[i];
                              return Coursecard(
                                course: c,
                                onEnroll: () => _openDetail(c),
                              );
                            },
                          ),
                  ),

                if (flagships.isEmpty && regulars.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: hPad,
                      vertical: 48,
                    ),
                    child: const _EmptyState(),
                  ),

                SizedBox(height: isMobile ? 24 : 40),
              ],
            ),
          );
        },
      );
    });
  }
}

// ── Horizontally scrolling filter pills ──
class _FilterBar extends StatelessWidget {
  final HomeController ctrl;
  final double hPad;
  const _FilterBar({required this.ctrl, required this.hPad});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: 42,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: hPad),
          scrollDirection: Axis.horizontal,
          itemCount: ctrl.filters.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (_, index) {
            final filter = ctrl.filters[index];
            final isSelected = ctrl.selectedFilter.value == filter;
            return GestureDetector(
              onTap: () => ctrl.changeFilter(filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.navyDark : Colors.white,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.navyDark
                        : AppColors.borderStrong,
                  ),
                ),
                child: Center(
                  child: Text(
                    filter,
                    style: GoogleFonts.outfit(
                      color: isSelected ? Colors.white : AppColors.navy,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FetchErrorState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onRetry;
  const _FetchErrorState({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.iconBgRed,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(icon, size: 28, color: AppColors.red),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: AppColors.gray,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: Text(
                  'Try again',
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
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        border: Border.all(color: AppColors.border, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_rounded, size: 36, color: AppColors.grayMuted),
          const SizedBox(height: 14),
          Text(
            'No courses match this filter',
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try a different category.',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}
