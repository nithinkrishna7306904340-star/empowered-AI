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

  List<Color> _gradientColors() {
    final palettes = [
      [const Color(0xFF1B2A4A), const Color(0xFF010029)],
      [const Color(0xFF2D1B4A), const Color(0xFF3A1E61)],
      [const Color(0xFF1A3A2A), const Color(0xFF1E4A34)],
      [const Color(0xFF3A2A1A), const Color(0xFF4A341E)],
      [const Color(0xFF1A2A3A), const Color(0xFF1E3A4A)],
      [const Color(0xFF3A1A1A), const Color(0xFF4A1E1E)],
    ];
    final index = widget.course.id.hashCode.abs() % palettes.length;
    return palettes[index];
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final course = widget.course;
    final colors = _gradientColors();

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.018 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: colors[0].withOpacity(_hovered ? 0.55 : 0.35),
                blurRadius: _hovered ? 32 : 20,
                offset: Offset(0, _hovered ? 14 : 8),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Decorative background circles
              Positioned(
                right: -40,
                top: -40,
                child: _Circle(size: 180, opacity: 0.05),
              ),
              Positioned(
                right: 30,
                top: 30,
                child: _Circle(size: 120, opacity: 0.04),
              ),
              Positioned(
                left: -20,
                bottom: -20,
                child: _Circle(size: 100, opacity: 0.03),
              ),

              Padding(
                padding: EdgeInsets.all(isMobile ? 20 : 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ── Top row: status badge + action button ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _StatusBadge(
                          isEnrolled: course.isEnrolled,
                          isflagshipcourse: course.isActive,
                        ),
                        _ActionButton(
                          isEnrolled: course.isEnrolled,
                          onTap: widget.onEnroll,
                        ),
                      ],
                    ),

                    SizedBox(height: isMobile ? 16 : 18),

                    // ── Title ──
                    Text(
                      "${course.title} Complete Program",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 22 : 20,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // ── Created by ──
                    Text(
                      'by Empowered Academy',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.45),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ── Description ──
                    Text(
                      course.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.68),
                        fontSize: isMobile ? 13 : 12.5,
                        height: 1.55,
                      ),
                    ),

                    // ── Keypoints ──
                    if (course.keypoints.isNotEmpty) ...[
                      SizedBox(height: isMobile ? 16 : 14),
                      Wrap(
                        spacing: 14,
                        runSpacing: 7,
                        children: course.keypoints
                            .take(3)
                            .map((kp) => _KeypointPill(label: kp))
                            .toList(),
                      ),
                    ],

                    SizedBox(height: isMobile ? 18 : 14),

                    Divider(color: Colors.white.withOpacity(0.1), height: 1),

                    SizedBox(height: isMobile ? 14 : 12),

                    // ── Price row ──
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          course.price == 0
                              ? 'FREE'
                              : '₹${NumberFormat('#,##,###').format(course.price)}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isMobile ? 28 : 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        if (course.price > 0) ...[
                          const SizedBox(width: 5),
                          Text(
                            '/ year',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.5),
                              fontSize: 13,
                            ),
                          ),
                        ],
                        const Spacer(),
                        Text(
                          'Learn more →',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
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

// ─────────────────────────────────────────────
// STATUS BADGE
// ─────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final bool isEnrolled;
  final bool isflagshipcourse;
  const _StatusBadge({
    required this.isEnrolled,
    required this.isflagshipcourse,
  });

  @override
  Widget build(BuildContext context) {
    final String label;
    final Color bgColor;

    if (isEnrolled) {
      label = '✅ Enrolled';
      bgColor = Colors.greenAccent.withOpacity(0.2);
    } else if (isflagshipcourse) {
      label = '⭐ Flagship Course';
      bgColor = Colors.white.withOpacity(0.12);
    } else {
      label = '🔒 Inactive';
      bgColor = Colors.redAccent.withOpacity(0.2);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.18), width: 1),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ACTION BUTTON
// ─────────────────────────────────────────────

class _ActionButton extends StatefulWidget {
  final bool isEnrolled;
  final VoidCallback? onTap;
  const _ActionButton({required this.isEnrolled, this.onTap});

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Text(
            widget.isEnrolled ? 'Go to Course →' : 'Enroll Now →',

            style: GoogleFonts.playfairDisplay(
              fontSize: 15,
              fontWeight: FontWeight.w900, // 🔥 EXACT MATCH
              height: 1.18,
              color: const Color(0xFF1A2B4A), // --navy
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// KEYPOINT PILL
// ─────────────────────────────────────────────

class _KeypointPill extends StatelessWidget {
  final String label;
  const _KeypointPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.check_circle_outline,
          color: Colors.white.withOpacity(0.55),
          size: 14,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.65),
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// DECORATIVE CIRCLE
// ─────────────────────────────────────────────

class _Circle extends StatelessWidget {
  final double size;
  final double opacity;
  const _Circle({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}
