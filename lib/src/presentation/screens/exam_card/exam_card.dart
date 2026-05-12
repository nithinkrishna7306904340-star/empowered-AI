// ExamCard tab — V6 design.
//
// Right-aligned course dropdown + a centered StartExamCard sourced from
// the currently selected enrolled course.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/screens/exam_card/widgets/start_exam_card.dart';
import 'package:empowered_ai/src/presentation/widgets/dropdown_selector.dart';
import 'package:empowered_ai/src/presentation/widgets/nocourse.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();

    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 24, 16),
        child: Obx(() {
          if (ctrl.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.navyDark),
            );
          }
          if (ctrl.enrolledCourses.isEmpty) return const NoCoursesWidget();
          final selected = ctrl.selectedCourse.value;
          if (selected == null) return const NoCoursesWidget();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  DropdownSelector(
                    value: selected.title,
                    items: ctrl.enrolledCourses
                        .map((course) => course.title)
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
              const SizedBox(height: 40),
              Center(
                child: StartExamCard(
                  title: selected.title,
                  subtitle: selected.description,
                  meta: selected.keypoints,
                  description: selected.description,
                  points: selected.keypoints,
                  onStart: () {
                    if (EasyLoading.isShow != true) {
                      ctrl.getqstns(courseId: selected.courseId);
                    }
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
