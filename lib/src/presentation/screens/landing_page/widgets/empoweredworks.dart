// "How EmpowerED Works" section — V6 design.
//
// Section eyebrow + Playfair title + sub, then a 4-up grid of numbered
// step cards (circle, emoji, title, description, tag pill).
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HowEmpoweredWorksSection extends StatelessWidget {
  const HowEmpoweredWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        int cols = 4;
        double hPad = 60;
        double titleSize = 42;
        if (width < 1200) {
          cols = 2;
          hPad = 40;
          titleSize = 34;
        }
        if (width < 700) {
          cols = 1;
          hPad = 20;
          titleSize = 28;
        }
        final isMobile = width < 700;

        return Container(
          color: AppColors.surfaceMuted,
          padding: EdgeInsets.symmetric(
            horizontal: hPad,
            vertical: isMobile ? 48 : 80,
          ),
          child: Column(
            children: [
              Text(
                'THE SYSTEM',
                style: GoogleFonts.dmMono(
                  letterSpacing: 3,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.red,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'How EmpowerED Works',
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Text(
                  'One guided journey. Four purposeful steps. Built for serious NEET aspirants.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: AppColors.gray,
                    fontSize: isMobile ? 14 : 16,
                    height: 1.7,
                  ),
                ),
              ),
              SizedBox(height: isMobile ? 36 : 60),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  crossAxisSpacing: isMobile ? 10 : 24,
                  mainAxisSpacing: isMobile ? 14 : 24,
                  childAspectRatio: isMobile ? 1.6 : 0.85,
                ),
                itemBuilder: (context, index) =>
                    _Step(index: index, isMobile: isMobile),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Step extends StatelessWidget {
  final int index;
  final bool isMobile;
  const _Step({required this.index, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final steps = [
      (
        '1',
        AppColors.navy,
        '📋',
        'Take the Test',
        '15-minute free diagnostic. Covers all NEET subjects. Benchmarks your current level accurately.',
        'FREE · 15 MIN',
      ),
      (
        '2',
        AppColors.red,
        '📊',
        'See Your Rank',
        'Instant rank, percentile, subject-wise breakdown, and AI-identified weak areas — in real time.',
        'INSTANT RESULTS',
      ),
      (
        '3',
        AppColors.green,
        '🌿',
        'Reset Your Mind',
        'Calm Corner activates automatically after each test. 2-minute breathing or frequency session.',
        'CALM CORNER',
      ),
      (
        '4',
        AppColors.navyMid,
        '🚀',
        'Improve with AI',
        'AI-curated study path, targeted courses, and intelligent feedback — focused exactly on your weak areas.',
        'AI + COURSES',
      ),
    ];
    final item = steps[index];

    return Column(
      children: [
        Container(
          width: isMobile ? 56 : 64,
          height: isMobile ? 56 : 64,
          decoration: BoxDecoration(
            color: item.$2,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: item.$2.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            item.$1,
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: isMobile ? 22 : 26,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 10 : 26),
        Text(item.$3, style: TextStyle(fontSize: isMobile ? 22 : 28)),
        SizedBox(height: isMobile ? 6 : 12),
        Text(
          item.$4,
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.w900,
            fontSize: isMobile ? 16 : 18,
            color: AppColors.ink,
          ),
        ),
        SizedBox(height: isMobile ? 6 : 10),
        Flexible(
          child: Text(
            item.$5,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: AppColors.gray,
              height: 1.6,
              fontSize: isMobile ? 12.5 : 13,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 8 : 14),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 10 : 12,
            vertical: isMobile ? 4 : 5,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceMuted,
            border: Border.all(color: AppColors.border, width: 1),
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Text(
            item.$6,
            style: GoogleFonts.dmMono(
              fontSize: isMobile ? 9.5 : 10,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w500,
              color: AppColors.grayMuted,
            ),
          ),
        ),
      ],
    );
  }
}
