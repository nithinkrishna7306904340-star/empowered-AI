// Regular course card — V6 .course-card design.
//
// Clean white card with a small tinted icon tile + subject tag in the header,
// title + description in the body, and a price + red "Enroll →" CTA in the
// footer. Subject color (green/navy/red) is inferred from the course exam +
// title so backend payloads need no extra fields.
//
// Used for every non-flagship course in the Courses screen.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

enum _Subject { biology, physics, chemistry, pg, mock }

class Coursecard extends StatefulWidget {
  final CourseModel course;
  final VoidCallback? onEnroll;

  const Coursecard({super.key, required this.course, this.onEnroll});

  @override
  State<Coursecard> createState() => _CoursecardState();
}

class _CoursecardState extends State<Coursecard> {
  bool _hovered = false;

  _Subject _detectSubject() {
    final t = widget.course.title.toLowerCase();
    final e = widget.course.exam.toUpperCase();
    if (t.contains('mock')) return _Subject.mock;
    if (e.contains('PG') ||
        t.contains('clinical') ||
        t.contains('pharma') ||
        t.contains('pathology') ||
        t.contains('biochem')) {
      return _Subject.pg;
    }
    if (t.contains('chem') ||
        t.contains('organic') ||
        t.contains('inorganic')) {
      return _Subject.chemistry;
    }
    if (t.contains('phys') ||
        t.contains('mechanic') ||
        t.contains('optic')) {
      return _Subject.physics;
    }
    // Default biology — covers NCERT, botany, zoology, physiology, genetics
    return _Subject.biology;
  }

  String _emojiFor(_Subject s) {
    final t = widget.course.title.toLowerCase();
    switch (s) {
      case _Subject.biology:
        if (t.contains('botany')) return '🌱';
        if (t.contains('zoology')) return '🐾';
        if (t.contains('physiology')) return '🧬';
        if (t.contains('genetics')) return '🧬';
        return '🌿';
      case _Subject.physics:
        if (t.contains('mechanic') || t.contains('optic')) return '🔭';
        return '⚛️';
      case _Subject.chemistry:
        if (t.contains('organic') && !t.contains('inorganic')) return '🧪';
        if (t.contains('inorganic')) return '🔬';
        return '⚗️';
      case _Subject.pg:
        if (t.contains('biochem')) return '🧫';
        if (t.contains('pharma') || t.contains('pathology')) return '💊';
        return '🏥';
      case _Subject.mock:
        if (t.contains('pg')) return '📊';
        return '📋';
    }
  }

  String _labelFor(_Subject s) {
    switch (s) {
      case _Subject.biology:
        return 'Biology';
      case _Subject.physics:
        return 'Physics';
      case _Subject.chemistry:
        return 'Chemistry';
      case _Subject.pg:
        return 'NEET PG';
      case _Subject.mock:
        return 'Mock Tests';
    }
  }

  ({Color fg, Color iconBg, Color tagBg}) _colorsFor(_Subject s) {
    switch (s) {
      case _Subject.biology:
        return (
          fg: AppColors.green,
          iconBg: AppColors.iconBgGreen,
          tagBg: AppColors.tagBgBio,
        );
      case _Subject.physics:
        return (
          fg: AppColors.navy,
          iconBg: AppColors.iconBgNavy,
          tagBg: AppColors.tagBgPhy,
        );
      case _Subject.chemistry:
        return (
          fg: AppColors.red,
          iconBg: AppColors.iconBgRed,
          tagBg: AppColors.tagBgChe,
        );
      case _Subject.pg:
        return (
          fg: AppColors.navyMid,
          iconBg: AppColors.iconBgNavy,
          tagBg: AppColors.tagBgPhy,
        );
      case _Subject.mock:
        return (
          fg: AppColors.red,
          iconBg: AppColors.iconBgRed,
          tagBg: AppColors.tagBgChe,
        );
    }
  }

  String _formatPrice() {
    if (widget.course.price == 0) return 'FREE';
    final n = NumberFormat('#,##,###').format(widget.course.price);
    return '₹$n';
  }

  String _duration() {
    // Prefer the first two keypoints if backend supplied them
    // (e.g. "160 lectures", "6 months"). Fall back to a single one.
    final kps = widget.course.keypoints;
    if (kps.length >= 2) return '${kps[0]} · ${kps[1]}';
    if (kps.length == 1) return kps[0];
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final subject = _detectSubject();
    final palette = _colorsFor(subject);
    final course = widget.course;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -3.0 : 0.0, 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border: Border.all(
            color: _hovered
                ? AppColors.navy.withValues(alpha: 0.15)
                : AppColors.border,
            width: 1.5,
          ),
          boxShadow: _hovered ? AppShadows.md : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Header: icon tile + subject tag ──
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: palette.iconBg,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _emojiFor(subject),
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: palette.tagBg,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                      child: Text(
                        _labelFor(subject).toUpperCase(),
                        style: GoogleFonts.dmMono(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                          color: palette.fg,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // ── Body: title + description + price/cta footer ──
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      course.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      course.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 12.5,
                        color: AppColors.gray,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.only(top: 12),
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: AppColors.border, width: 1),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _formatPrice(),
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navy,
                                  ),
                                ),
                                if (_duration().isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    _duration(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      color: AppColors.gray,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          course.isEnrolled
                              ? const _EnrolledBadge()
                              : _EnrollButton(onTap: widget.onEnroll),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Red "Enroll →" button (V6 .cc-enroll-btn) ──
class _EnrollButton extends StatefulWidget {
  final VoidCallback? onTap;
  const _EnrollButton({this.onTap});

  @override
  State<_EnrollButton> createState() => _EnrollButtonState();
}

class _EnrollButtonState extends State<_EnrollButton> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onTap?.call();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.95 : (_hover ? 1.02 : 1.0),
          duration: const Duration(milliseconds: 120),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              color: _hover ? AppColors.redDark : AppColors.red,
              borderRadius: BorderRadius.circular(AppRadii.sm),
            ),
            child: Text(
              'Enroll →',
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Green "✓ Enrolled" badge (V6 .cc-enrolled-badge) ──
class _EnrolledBadge extends StatelessWidget {
  const _EnrolledBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadii.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_rounded, size: 14, color: AppColors.green),
          const SizedBox(width: 4),
          Text(
            'Enrolled',
            style: GoogleFonts.outfit(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}
