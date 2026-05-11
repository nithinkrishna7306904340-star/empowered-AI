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
    final horizontalPadding = _horizontalPadding(width);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: horizontalPadding,
        right: horizontalPadding,
        top: isMobile ? 30 : 50,
        bottom: isMobile ? 20 : 30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔴 LABEL
          Text(
            "COURSE CATALOG",
            style: GoogleFonts.dmMono(
              fontSize: 10.5,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFD72638),
            ),
          ),

          const SizedBox(height: 12),

          // 🎯 TITLE
          RichText(
            text: TextSpan(
              style: GoogleFonts.roboto(
                fontSize: isMobile ? 28 : 38,
                fontWeight: FontWeight.w800,
                height: 1.18,
                color: const Color(0xff1B1B1B),
              ),
              children: const [
                TextSpan(text: "15+ "),
                TextSpan(text: "Courses. Every NEET Need Covered."),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // 📝 SUBTEXT
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              "From flagship full programs to subject-specific deep dives — "
              "find the course that matches exactly where you are.",
              style: GoogleFonts.roboto(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                height: 1.8,
                color: const Color(0xff6B7280),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
