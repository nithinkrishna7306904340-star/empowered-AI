import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:empowered_ai/src/presentation/controller/course/course_controller.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

// V6 subject palette — mirrors course_card.dart so the detail page
// inherits the same accent the user tapped through.
enum _Subject { biology, physics, chemistry, pg, mock }

typedef _SubjectPalette = ({Color fg, Color iconBg, Color tagBg, String emoji, String label});

_Subject _detectSubject(CourseModel c) {
  final t = c.title.toLowerCase();
  final e = c.exam.toUpperCase();
  if (t.contains('mock')) return _Subject.mock;
  if (e.contains('PG') ||
      t.contains('clinical') ||
      t.contains('pharma') ||
      t.contains('pathology') ||
      t.contains('biochem')) {
    return _Subject.pg;
  }
  if (t.contains('chem') || t.contains('organic') || t.contains('inorganic')) {
    return _Subject.chemistry;
  }
  if (t.contains('phys') || t.contains('mechanic') || t.contains('optic')) {
    return _Subject.physics;
  }
  return _Subject.biology;
}

_SubjectPalette _paletteFor(CourseModel c) {
  final t = c.title.toLowerCase();
  switch (_detectSubject(c)) {
    case _Subject.biology:
      final emoji = t.contains('botany')
          ? '🌱'
          : t.contains('zoology')
              ? '🐾'
              : (t.contains('physiology') || t.contains('genetics'))
                  ? '🧬'
                  : '🌿';
      return (fg: AppColors.green, iconBg: AppColors.iconBgGreen, tagBg: AppColors.tagBgBio, emoji: emoji, label: 'Biology');
    case _Subject.physics:
      final emoji = (t.contains('mechanic') || t.contains('optic')) ? '🔭' : '⚛️';
      return (fg: AppColors.navy, iconBg: AppColors.iconBgNavy, tagBg: AppColors.tagBgPhy, emoji: emoji, label: 'Physics');
    case _Subject.chemistry:
      final emoji = t.contains('organic') && !t.contains('inorganic')
          ? '🧪'
          : t.contains('inorganic')
              ? '🔬'
              : '⚗️';
      return (fg: AppColors.red, iconBg: AppColors.iconBgRed, tagBg: AppColors.tagBgChe, emoji: emoji, label: 'Chemistry');
    case _Subject.pg:
      final emoji = t.contains('biochem')
          ? '🧫'
          : (t.contains('pharma') || t.contains('pathology'))
              ? '💊'
              : '🏥';
      return (fg: AppColors.navyMid, iconBg: AppColors.iconBgNavy, tagBg: AppColors.tagBgPhy, emoji: emoji, label: 'NEET PG');
    case _Subject.mock:
      final emoji = t.contains('pg') ? '📊' : '📋';
      return (fg: AppColors.red, iconBg: AppColors.iconBgRed, tagBg: AppColors.tagBgChe, emoji: emoji, label: 'Mock Tests');
  }
}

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
        backgroundColor: AppColors.surfaceMuted,
        appBar: AppBar(
          backgroundColor: AppColors.surfaceMuted,
          elevation: 0,
          leading: const SizedBox(),
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined, color: AppColors.navyDark),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.bookmark_border, color: AppColors.navyDark),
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
                  _SubjectHeader(course: course),
                  const SizedBox(height: 16),
                  Text(
                    "${course.title} Complete Program",
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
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
                      _SubjectHeader(course: course),
                      const SizedBox(height: 14),
                      Text(
                        "${course.title} Complete Program",
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                          height: 1.25,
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
          style: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppColors.navyDark,
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.iconBgNavy,
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
          child: const Text(
            'One-time payment',
            style: TextStyle(
              color: AppColors.navyDark,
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
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: AppColors.iconBgNavy,
      borderRadius: BorderRadius.circular(AppRadii.pill),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.navyDark),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.navyDark,
          ),
        ),
      ],
    ),
  );
}

// V6 subject header: icon tile + subject pill, taken from the course
// card the user tapped through. Gives the detail page a colored
// anchor instead of dropping straight into a navy title.
class _SubjectHeader extends StatelessWidget {
  final CourseModel course;
  const _SubjectHeader({required this.course});

  @override
  Widget build(BuildContext context) {
    final p = _paletteFor(course);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: p.iconBg,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          alignment: Alignment.center,
          child: Text(p.emoji, style: const TextStyle(fontSize: 22)),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: p.tagBg,
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Text(
            p.label.toUpperCase(),
            style: GoogleFonts.dmMono(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.1,
              color: p.fg,
            ),
          ),
        ),
      ],
    );
  }
}

// Section heading: Playfair Display title (matches the hero) with a
// 32px red accent bar underneath. Used for "About Course",
// "What Will I Learn?", "A Course By".
class _SectionTitle extends StatelessWidget {
  final String label;
  final double fontSize;
  const _SectionTitle(this.label, {this.fontSize = 22});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.playfairDisplay(
            fontSize: fontSize,
            fontWeight: FontWeight.w800,
            color: AppColors.navyDark,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 32,
          height: 3,
          decoration: BoxDecoration(
            color: AppColors.red,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _SectionTabBar extends StatelessWidget {
  const _SectionTabBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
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
          color: isActive ? AppColors.red : Colors.transparent,
          width: 3,
        ),
      ),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: isActive ? AppColors.navyDark : AppColors.gray,
        fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
        fontSize: 14,
        letterSpacing: 0.2,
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
        const _SectionTitle('About Course'),
        const SizedBox(height: 12),
        Text(
          course.detailedDescription,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            height: 1.6,
            color: AppColors.gray,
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
        const _SectionTitle('What Will I Learn?'),
        const SizedBox(height: 16),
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
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      height: 1.6,
                      color: AppColors.gray,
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
  // createdBy from backend is an opaque code, not a display name, so the
  // original screen hardcoded the academy name + "R" avatar. We keep that.
  final String createdBy;
  final _SubjectPalette? palette;
  const _InstructorSection({required this.createdBy, this.palette});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('A Course By', fontSize: 16),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.navyDark,
                child: Text(
                  'R',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'RedCross Academy Kottayam',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    'Course Instructor',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.gray,
                    ),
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
        color: AppColors.iconBgNavy,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.navyDark),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppColors.navyDark),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Enrolled until ${formatDate(expiresAt)}',
              style: const TextStyle(
                color: AppColors.navyDark,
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
    final palette = _paletteFor(course);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.card,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Subject-color accent strip across the top of the card.
            Container(height: 4, color: palette.fg),
            Padding(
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
                          color: AppColors.iconBgGreen,
                          borderRadius: BorderRadius.circular(AppRadii.lg),
                          border: Border.all(color: AppColors.green),
                        ),
                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.verified_rounded, color: AppColors.green),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Course purchased successfully.\nGo to Exams to attend the exams.',
                                style: TextStyle(
                                  color: AppColors.green,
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _PriceBlock(price: course.price),
                          const SizedBox(height: 20),
                          _PurchaseButton(courseId: course.id),
                          const SizedBox(height: 12),
                          _EnrolledBanner(expiresAt: '${liveCourse.trialEndsAt}'),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _PriceBlock(price: course.price),
                        const SizedBox(height: 20),
                        _PurchaseButton(courseId: course.id),
                        const SizedBox(height: 12),
                        _FreeTrialButton(courseId: course.id),
                      ],
                    );
                  }),

                  const SizedBox(height: 24),
                  Container(height: 1, color: AppColors.border),
                  const SizedBox(height: 18),
                  const _CourseMetaRow(),
                  const SizedBox(height: 28),
                  _InstructorSection(
                    createdBy: course.createdBy,
                    palette: palette,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// V6 price block — Playfair price + "Lifetime access" pill + subline.
// Lives at the top of the sticky purchase card so users see the
// commitment before the CTA.
class _PriceBlock extends StatelessWidget {
  final double price;
  const _PriceBlock({required this.price});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '₹${NumberFormat('#,##,###').format(price)}',
              style: GoogleFonts.playfairDisplay(
                fontSize: 34,
                fontWeight: FontWeight.w900,
                color: AppColors.navyDark,
                height: 1.0,
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                'INR',
                style: GoogleFonts.dmMono(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.gray,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.iconBgGreen,
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.all_inclusive_rounded, size: 12, color: AppColors.green),
                  const SizedBox(width: 4),
                  Text(
                    'Lifetime access',
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '· One-time payment',
              style: GoogleFonts.outfit(
                fontSize: 11.5,
                color: AppColors.gray,
              ),
            ),
          ],
        ),
      ],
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
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -4),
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
              color: AppColors.iconBgGreen,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border.all(color: AppColors.green),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_rounded, color: AppColors.green),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Course purchased successfully.\nGo to Exams to attend the exams.',
                    style: TextStyle(
                      color: AppColors.green,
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
                      color: AppColors.navyDark,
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
            backgroundColor: AppColors.navyDark,
            disabledBackgroundColor: AppColors.navyDark.withValues(alpha: 0.6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.md),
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.xl)),
        title: const Text(
          'Confirm Purchase',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.navyDark,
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
            child: const Text('Cancel', style: TextStyle(color: AppColors.gray)),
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
                backgroundColor: AppColors.navyDark,
                disabledBackgroundColor: AppColors.navyDark.withValues(alpha: 0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.md),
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
                    color: AppColors.navyDark,
                    strokeWidth: 2,
                  ),
                )
              : const Icon(
                  Icons.play_lesson_outlined,
                  size: 20,
                  color: AppColors.navyDark,
                ),
          label: Text(
            isLoading ? 'Activating…' : 'Free 5-Day Trial',
            style: const TextStyle(
              color: AppColors.navyDark,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.navyDark, width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.md),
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.xl)),
        title: const Text(
          'Start Free Trial',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.navyDark,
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
              style: TextStyle(color: AppColors.gray),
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
                backgroundColor: AppColors.navyDark,
                disabledBackgroundColor: AppColors.navyDark.withValues(alpha: 0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.md),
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
