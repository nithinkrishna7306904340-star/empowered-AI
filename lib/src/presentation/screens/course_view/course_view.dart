import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:empowered_ai/src/presentation/controller/course/course_controller.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class CourseDetailScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    final home = Get.find<HomeController>();

    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 1024;
    final isTablet = w >= 600 && w < 1024;

    return Obx(() {
      final liveCourse = home.getCourseById(courseId);

      if (liveCourse == null) {
        return const Scaffold(body: Center(child: Text("Course not found")));
      }

      final ctrl = Get.put(CourseController(course: liveCourse), tag: courseId);

      return Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF5F7FA),
          elevation: 0,
          leading: const SizedBox(),
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined, color: Color(0xFF010029)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.bookmark_border, color: Color(0xFF010029)),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Obx(() {
          final updatedCourse = ctrl.currentCourse.value;

          return isDesktop
              ? _DesktopLayout(course: updatedCourse)
              : _MobileTabletLayout(course: updatedCourse, isTablet: isTablet);
        }),
      );
    });
  }
}

class _DesktopLayout extends StatelessWidget {
  final CourseModel course;
  const _DesktopLayout({required this.course});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${course.title} Complete Program",
                    style: GoogleFonts.inter(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF010029),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _SectionTabBar(),
                  const SizedBox(height: 24),
                  _AboutSection(course: course),
                  const SizedBox(height: 24),
                  _KeypointsSection(course: course),
                  const SizedBox(height: 32),
                ],
              ),
            ),
            const SizedBox(width: 32),

            SizedBox(width: 340, child: _StickyPurchaseCard(course: course)),
          ],
        ),
      ),
    );
  }
}

class _MobileTabletLayout extends StatelessWidget {
  final CourseModel course;
  final bool isTablet;
  const _MobileTabletLayout({required this.course, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final hPad = isTablet ? 24.0 : 16.0;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${course.title} Complete Program",
                        style: GoogleFonts.inter(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF010029),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _PriceRow(price: course.price),
                      const SizedBox(height: 20),
                      const _CourseMetaRow(),
                      const SizedBox(height: 20),
                      const _SectionTabBar(),
                      const SizedBox(height: 20),
                      _AboutSection(course: course),
                      const SizedBox(height: 20),
                      _KeypointsSection(course: course),
                      const SizedBox(height: 24),
                      _InstructorSection(createdBy: course.createdBy),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // ✅ Pass live course so bar always reflects current enrolment state
        _BottomActionBar(course: course),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════
//  PRICE ROW
// ═══════════════════════════════════════════════════════════════

class _PriceRow extends StatelessWidget {
  final double price;
  const _PriceRow({required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '₹${NumberFormat('#,##,###').format(price)}',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Color(0xFF010029),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFE3F2FD),
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Text(
            'One-time payment',
            style: TextStyle(
              color: Color(0xFF010029),
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}

class _CourseMetaRow extends StatelessWidget {
  const _CourseMetaRow();

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 16,
      runSpacing: 10,
      children: [
        _MetaChip(icon: Icons.signal_cellular_alt, label: 'Beginner Level'),
        _MetaChip(icon: Icons.group_outlined, label: '16,097 Enrolled'),
        _MetaChip(icon: Icons.access_time, label: '143 hrs Duration'),
        _MetaChip(icon: Icons.update, label: 'Dec 2024 Updated'),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 16, color: const Color(0xFF010029)),
      const SizedBox(width: 5),
      Text(
        label,
        style: const TextStyle(fontSize: 13, color: Color(0xFF555555)),
      ),
    ],
  );
}

class _SectionTabBar extends StatelessWidget {
  const _SectionTabBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
      ),
      child: const Row(
        children: [_TabItem(label: 'Course Info', isActive: true)],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  const _TabItem({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: isActive ? const Color(0xFF010029) : Colors.transparent,
          width: 2.5,
        ),
      ),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: isActive ? const Color(0xFF010029) : Colors.grey,
        fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
        fontSize: 14,
      ),
    ),
  );
}

class _AboutSection extends StatelessWidget {
  final CourseModel course;
  const _AboutSection({required this.course});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About Course',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF010029),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          course.detailedDescription,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: const Color(0xff444651),
          ),
        ),
      ],
    );
  }
}

class _KeypointsSection extends StatelessWidget {
  final CourseModel course;
  const _KeypointsSection({required this.course});

  @override
  Widget build(BuildContext context) {
    final points = course.keypoints;
    if (points.isEmpty) return const SizedBox.shrink();

    final w = MediaQuery.of(context).size.width;
    final twoCol = w >= 700;
    final mid = (points.length / 2).ceil();
    final left = points.sublist(0, mid);
    final right = points.sublist(mid);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'What Will I Learn?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF010029),
          ),
        ),
        const SizedBox(height: 14),
        twoCol
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _PointsList(items: left)),
                  const SizedBox(width: 16),
                  Expanded(child: _PointsList(items: right)),
                ],
              )
            : _PointsList(items: points),
      ],
    );
  }
}

class _PointsList extends StatelessWidget {
  final List<String> items;
  const _PointsList({required this.items});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: items
        .map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    "• $item",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: const Color(0xff444651),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        .toList(),
  );
}

class _InstructorSection extends StatelessWidget {
  final String createdBy;
  const _InstructorSection({required this.createdBy});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'A Course By',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF010029),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFF010029),
                child: const Text(
                  "R",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "RedCross Academy Kottayam",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  Text(
                    'Course Instructor',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EnrolledBanner extends StatelessWidget {
  final String expiresAt;

  const _EnrolledBanner({required this.expiresAt});

  String formatDate(String value) {
    // Defensive: trialEndsAt can be null on paid courses (no expiry) or
    // when the backend hasn't set it yet. Callers interpolate it via
    // `'${liveCourse.trialEndsAt}'` which produces the literal string
    // 'null' — DateTime.parse('null') would throw FormatException.
    if (value.isEmpty || value == 'null') return 'lifetime';
    try {
      final utcDate = DateTime.parse(value).toLocal();
      return DateFormat('dd MMM yyyy, hh:mm a').format(utcDate);
    } catch (_) {
      return value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF010029)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF010029)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Enrolled until ${formatDate(expiresAt)}',
              style: const TextStyle(
                color: Color(0xFF010029),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StickyPurchaseCard extends StatelessWidget {
  final CourseModel course;
  const _StickyPurchaseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<CourseController>(tag: course.id);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final liveCourse = ctrl.currentCourse.value;

              if (liveCourse.paymentStatus == 'paid') {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF2E7D32)),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.verified_rounded, color: Color(0xFF2E7D32)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Course purchased successfully.\nGo to Exams to attend the exams.',
                          style: TextStyle(
                            color: Color(0xFF1B5E20),
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              if (liveCourse.isEnrolled) {
                return Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          '₹${NumberFormat('#,##,###').format(course.price)}',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF010029),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _PurchaseButton(courseId: course.id),
                    const SizedBox(height: 12),
                    _EnrolledBanner(expiresAt: '${liveCourse.trialEndsAt}'),
                  ],
                );
              }

              return Column(
                children: [
                  _PurchaseButton(courseId: course.id),
                  const SizedBox(height: 12),
                  _FreeTrialButton(courseId: course.id),
                ],
              );
            }),

            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 16),
            const _CourseMetaRow(),
            const SizedBox(height: 34),
            _InstructorSection(createdBy: course.createdBy),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
//  BOTTOM ACTION BAR  (mobile / tablet)
// ═══════════════════════════════════════════════════════════════

class _BottomActionBar extends StatelessWidget {
  final CourseModel course;
  const _BottomActionBar({required this.course});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<CourseController>(tag: course.id);

    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      // ✅ Obx here so the bar switches between enrolled banner and buttons
      child: Obx(() {
        final liveCourse = ctrl.currentCourse.value;

        if (liveCourse.paymentStatus == 'paid') {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2E7D32)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_rounded, color: Color(0xFF2E7D32)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Course purchased successfully.\nGo to Exams to attend the exams.',
                    style: TextStyle(
                      color: Color(0xFF1B5E20),
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        if (liveCourse.isEnrolled) {
          return Column(
            children: [
              Row(
                children: [
                  Text(
                    '₹${NumberFormat('#,##,###').format(course.price)}',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF010029),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _PurchaseButton(courseId: course.id),
              const SizedBox(height: 12),
              _EnrolledBanner(expiresAt: '${liveCourse.trialEndsAt}'),
            ],
          );
        }

        return Column(
          children: [
            _PurchaseButton(courseId: course.id),
            const SizedBox(height: 12),
            _FreeTrialButton(courseId: course.id),
          ],
        );
      }),
    );
  }
}

class _PurchaseButton extends StatelessWidget {
  final String courseId;
  const _PurchaseButton({required this.courseId});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<CourseController>(tag: courseId);

    return Obx(() {
      final isLoading = ctrl.paymentLoading.value;
      final liveCourse = ctrl.currentCourse.value;

      return SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton.icon(
          // Disable while payment is in progress
          onPressed: isLoading
              ? null
              : () => _showDialog(context, ctrl, liveCourse),
          icon: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Icon(
                  Icons.shopping_cart_outlined,
                  size: 20,
                  color: Colors.white,
                ),
          label: Text(
            isLoading
                ? 'Processing…'
                : 'Buy ₹${NumberFormat('#,##,###').format(liveCourse.price)}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF010029),
            disabledBackgroundColor: const Color(0xFF010029).withValues(alpha: 0.6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
        ),
      );
    });
  }

  void _showDialog(
    BuildContext context,
    CourseController ctrl,
    CourseModel course,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Confirm Purchase',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF010029),
          ),
        ),
        content: Text(
          'You are about to purchase "${course.title}" for '
          '₹${NumberFormat('#,##,###').format(course.price)}.\n\n'
          'You will get lifetime access to all materials.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),

          Obx(() {
            final isLoading = ctrl.paymentLoading.value;

            return ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      Navigator.pop(dialogContext);

                      await ctrl.purchase(courseId: course.id);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF010029),
                disabledBackgroundColor: const Color(
                  0xFF010029,
                ).withValues(alpha: 0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'Pay ₹${NumberFormat('#,##,###').format(course.price)}',
                      style: const TextStyle(color: Colors.white),
                    ),
            );
          }),
        ],
      ),
    );
  }
}

class _FreeTrialButton extends StatelessWidget {
  final String courseId;
  const _FreeTrialButton({required this.courseId});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<CourseController>(tag: courseId);

    return Obx(() {
      final isLoading = ctrl.enrollLoading.value;
      final liveCourse = ctrl.currentCourse.value;

      return SizedBox(
        width: double.infinity,
        height: 50,
        child: OutlinedButton.icon(
          onPressed: isLoading
              ? null
              : () => _showDialog(context, ctrl, liveCourse),
          icon: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Color(0xFF010029),
                    strokeWidth: 2,
                  ),
                )
              : const Icon(
                  Icons.play_lesson_outlined,
                  size: 20,
                  color: Color(0xFF010029),
                ),
          label: Text(
            isLoading ? 'Activating…' : 'Free 5-Day Trial',
            style: const TextStyle(
              color: Color(0xFF010029),
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Color(0xFF010029), width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );
    });
  }

  void _showDialog(
    BuildContext context,
    CourseController ctrl,
    CourseModel course,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Start Free Trial',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF010029),
          ),
        ),
        content: Text(
          'Get 5 days of FREE access to "${course.title}".\n\n'
          'This is a one-time trial offer for this course. '
          'Once enrolled, your access will automatically expire after 5 days.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Maybe Later',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          // ✅ Obx inside dialog so the confirm button also shows a spinner
          Obx(() {
            final isLoading = ctrl.enrollLoading.value;
            return ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () {
                      ctrl.enrollCourse(courseId: course.id);
                      Get.back();
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF010029),
                disabledBackgroundColor: const Color(
                  0xFF010029,
                ).withValues(alpha: 0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Start Free Trial',
                      style: TextStyle(color: Colors.white),
                    ),
            );
          }),
        ],
      ),
    );
  }
}
