// Course catalog section header — V6 design.
//
// Renders the red "COURSE CATALOG" label, the big Playfair title, and the
// muted subtitle that sits above the filter pills.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CourseHeader extends StatelessWidget {
  const CourseHeader({super.key});

  static bool _isMobile(double w) => w < 600;
  static bool _isTablet(double w) => w >= 600 && w < 1024;

  static double _horizontalPadding(double w) {
    if (_isMobile(w)) return 12;
    if (_isTablet(w)) return 20;
    return 24;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = _isMobile(width);
    final hPad = _horizontalPadding(width);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: hPad,
        right: hPad,
        top: isMobile ? 28 : 48,
        bottom: isMobile ? 18 : 28,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'COURSE CATALOG',
            style: GoogleFonts.dmMono(
              fontSize: 10.5,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
              color: AppColors.red,
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              style: GoogleFonts.playfairDisplay(
                fontSize: isMobile ? 28 : 38,
                fontWeight: FontWeight.w900,
                height: 1.15,
                color: AppColors.ink,
              ),
              children: const [
                TextSpan(text: '15+ '),
                TextSpan(text: 'Courses. Every NEET Need Covered.'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'From flagship full programs to subject-specific deep dives — '
              'find the course that matches exactly where you are.',
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                height: 1.7,
                color: AppColors.gray,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
