// Exam page — V6 design.
//
// Centered column with the exam HeaderCard, the list of QuestionCards
// (one per question), and a red "Submit Exam" CTA at the bottom-right.
// Background is the V6 surface-muted gray so cards visually separate.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/presentation/controller/exam/exam_controller.dart';
import 'package:empowered_ai/src/presentation/screens/exam/widgets/header.dart';
import 'package:empowered_ai/src/presentation/screens/exam/widgets/qstn_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ExamPageview extends StatelessWidget {
  const ExamPageview({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ExamController>();

    return Scaffold(
      backgroundColor: AppColors.light,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderCard(ctrl: ctrl),
                  const SizedBox(height: 16),
                  Obx(
                    () => Column(
                      children: List.generate(ctrl.questions.length, (index) {
                        final q = ctrl.questions[index];
                        return QuestionCard(
                          index: index,
                          question: q.text,
                          options: q.options,
                          selected: ctrl.answers[q.id],
                          onSelect: (v) => ctrl.selectAnswer(q.id, v),
                          isLast: false,
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: 200,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shadowColor: AppColors.red.withValues(alpha: 0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadii.md),
                          ),
                        ),
                        onPressed: () {
                          if (EasyLoading.isShow == false) {
                            ctrl.submitExam();
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Submit Exam',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
