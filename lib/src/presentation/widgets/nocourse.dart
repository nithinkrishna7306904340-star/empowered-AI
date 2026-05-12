import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NoCoursesWidget extends StatelessWidget {
  const NoCoursesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xfff5f6f8),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image
          Image.asset(
            "assets/images/no_course.png", // <-- your asset path
            height: 200,
          ),

          const SizedBox(height: 20),

          // Title
          Text(
            "No courses yet",
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          // Description
          Text(
            "You haven't enrolled in any courses.\nStart learning today!",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 14, color: Colors.grey.shade600),
          ),

          const SizedBox(height: 16),

          const SizedBox(height: 40),

          // Bottom cards
          Row(
            children: const [
              Expanded(
                child: _InfoCard(
                  icon: Icons.trending_up,
                  title: "Trending Now",
                  subtitle:
                      "See what other learners are focusing on this week.",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _InfoCard(
                  icon: Icons.school,
                  title: "Learning Paths",
                  subtitle:
                      "Guided journeys from beginner to professional mastery.",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _InfoCard(
                  icon: Icons.verified,
                  title: "Certifications",
                  subtitle:
                      "Earn industry-recognized credentials as you learn.",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.blueAccent),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
