// Flagship course card — V6 .flagship-card design.
//
// Used only for `course.isFlagship == true`. Renders a dark gradient card
// with the brand "flagship" badge, big Playfair title, key meta items, a
// large price, and a contrasting white CTA button.
//
// NEET-UG-style courses get a navy gradient; NEET-PG-style get a red gradient.
// Backend wiring (controllers, models) is unchanged — only visuals change.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class FlagshipCard extends StatefulWidget {
  final CourseModel course;
  final VoidCallback? onEnroll;

  const FlagshipCard({super.key, required this.course, this.onEnroll});

  @override
  State<FlagshipCard> createState() => _FlagshipCardState();
}

class _FlagshipCardState extends State<FlagshipCard> {
  bool _hovered = false;

  // V6 uses a fixed navy gradient for NEET UG and a fixed red gradient for
  // NEET PG. We pick based on the `exam` field rather than a random hash,
  // so the same course always gets the same gradient.
  List<Color> _gradientColors() {
    final exam = widget.course.exam.toUpperCase();
    final isPg = exam.contains('PG');
    if (isPg) {
      return const [AppColors.redDark, AppColors.red];
    }
    return const [AppColors.navy, AppColors.navyMid];
  }

  String _formatPrice() {
    if (widget.course.price == 0) return 'FREE';
    final n = NumberFormat('#,##,###').format(widget.course.price);
    return '₹$n';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;
    final course = widget.course;
    final colors = _gradientColors();

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -3.0 : 0.0, 0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppRadii.xl),
          boxShadow: [
            BoxShadow(
              color: colors[0].withValues(alpha: _hovered ? 0.45 : 0.28),
              blurRadius: _hovered ? 28 : 18,
              offset: Offset(0, _hovered ? 12 : 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.xl),
          child: Stack(
            children: [
              // Decorative top-right circle (V6 .fc-neetug::after / .fc-neetpg::after)
              Positioned(
                top: -60,
                right: -60,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.05),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 22 : 26,
                  vertical: isMobile ? 24 : 28,
                ),
                child: isMobile
                    ? _buildContent(course, isMobile: true)
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildContent(course, isMobile: false)),
                          const SizedBox(width: 16),
                          _buildRightCta(course),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(CourseModel course, {required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _FlagshipBadge(isEnrolled: course.isEnrolled),
        const SizedBox(height: 10),
        Text(
          course.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: isMobile ? 24 : 22,
            fontWeight: FontWeight.w900,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          course.description,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Outfit',
            color: Colors.white.withValues(alpha: 0.65),
            fontSize: 13,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        if (course.keypoints.isNotEmpty)
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: course.keypoints
                .take(3)
                .map((kp) => _MetaItem(label: kp))
                .toList(),
          ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              _formatPrice(),
              style: GoogleFonts.playfairDisplay(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (course.price > 0) ...[
              const SizedBox(width: 6),
              Text(
                '/ year',
                style: TextStyle(
                  fontFamily: 'Outfit',
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ],
        ),
        if (isMobile) ...[
          const SizedBox(height: 16),
          _buildRightCta(course),
        ],
      ],
    );
  }

  Widget _buildRightCta(CourseModel course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        _WhiteCardButton(
          label: course.isEnrolled ? 'Open Course →' : 'Enroll Now →',
          onTap: widget.onEnroll,
        ),
        const SizedBox(height: 12),
        Text(
          course.isEnrolled
              ? 'Access active'
              : 'Includes Calm Corner + AI Engine',
          textAlign: TextAlign.end,
          style: TextStyle(
            fontFamily: 'Outfit',
            color: Colors.white.withValues(alpha: 0.4),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

// ── Badge: "⭐ Flagship Course" (+ "· ✓ Enrolled" when applicable) ──
class _FlagshipBadge extends StatelessWidget {
  final bool isEnrolled;
  const _FlagshipBadge({required this.isEnrolled});

  @override
  Widget build(BuildContext context) {
    final text = isEnrolled
        ? '⭐ FLAGSHIP COURSE · ✓ ENROLLED'
        : '⭐ FLAGSHIP COURSE';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.dmMono(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

// ── Meta item (keypoint pill) ──
class _MetaItem extends StatelessWidget {
  final String label;
  const _MetaItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.check_rounded,
          size: 14,
          color: Colors.white.withValues(alpha: 0.55),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Outfit',
            color: Colors.white.withValues(alpha: 0.55),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

// ── White CTA button (V6 .btn-white-card) ──
class _WhiteCardButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  const _WhiteCardButton({required this.label, this.onTap});

  @override
  State<_WhiteCardButton> createState() => _WhiteCardButtonState();
}

class _WhiteCardButtonState extends State<_WhiteCardButton> {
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
          scale: _pressed ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
            decoration: BoxDecoration(
              color: _hover ? AppColors.cream : Colors.white,
              borderRadius: BorderRadius.circular(AppRadii.sm),
              boxShadow: AppShadows.sm,
            ),
            child: Text(
              widget.label,
              style: GoogleFonts.outfit(
                color: AppColors.navy,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
