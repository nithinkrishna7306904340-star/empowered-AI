import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/screens/course_view/course_view.dart';
import 'package:empowered_ai/src/presentation/screens/courses/widgets/banner.dart';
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

  static double _gap(double w) => _isMobile(w) ? 12 : 16;

  static int _columns(double w) {
    if (_isMobile(w)) return 1;
    return 2;
  }

  static double _cardHeight(double w) {
    if (_isMobile(w)) return 320;
    if (_isTablet(w)) return 305;
    return 295;
  }

  void _openDetail(course) {
    Get.to(() => CourseDetailScreen(courseId: course.id));
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (ctrl.courseLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFF010029)),
        );
      }

      final courses = ctrl.filteredCourses;

      return LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final isMobile = _isMobile(width);
          final gap = _gap(width);
          final horizontalPadding = _horizontalPadding(width);

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CourseHeader(),

                SizedBox(height: isMobile ? 16 : 24),

                Obx(
                  () => SizedBox(
                    height: 42,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemCount: ctrl.filters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (_, index) {
                        final filter = ctrl.filters[index];

                        final isSelected = ctrl.selectedFilter.value == filter;

                        return GestureDetector(
                          onTap: () => ctrl.changeFilter(filter),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: EdgeInsets.only(
                              left: 12,
                              right: 12,
                              top: 5,
                              bottom: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF010029)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF010029)
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                filter,
                                style: GoogleFonts.roboto(
                                  color: isSelected
                                      ? Colors.white
                                      : Color(0xff1B1B1B),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                SizedBox(height: isMobile ? 16 : 24),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),

                  child: isMobile
                      ? ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: courses.length,
                          padding: EdgeInsets.zero,
                          separatorBuilder: (_, __) => SizedBox(height: gap),
                          itemBuilder: (_, index) {
                            final course = courses[index];

                            return FlagshipCard(
                              course: course,
                              onEnroll: () => _openDetail(course),
                            );
                          },
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: courses.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: _columns(width),
                                crossAxisSpacing: gap,
                                mainAxisSpacing: gap,
                                mainAxisExtent: _cardHeight(width),
                              ),
                          itemBuilder: (_, index) {
                            final course = courses[index];

                            return FlagshipCard(
                              course: course,
                              onEnroll: () => _openDetail(course),
                            );
                          },
                        ),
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
