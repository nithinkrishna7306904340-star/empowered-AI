// Exam result screen — V6 design.
//
// Big navy hero card showing the final score + accuracy ring, then a
// responsive grid of three white cards: rank, AI Mentor insight, and
// weak areas. All driven from ExamResultModel.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/data/models/exam_result_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExamResultScreen extends StatelessWidget {
  final ExamResultModel result;

  const ExamResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 700;
    final isTablet = size.width >= 700 && size.width < 1050;

    return Scaffold(
      backgroundColor: AppColors.light,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 14 : 24,
              vertical: isMobile ? 14 : 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1150),
              child: Column(
                children: [
                  _topCard(isMobile),
                  const SizedBox(height: 18),
                  if (isMobile)
                    Column(
                      children: [
                        _rankCard(),
                        const SizedBox(height: 14),
                        _mentorCard(),
                        const SizedBox(height: 14),
                        _weakAreaCard(),
                      ],
                    )
                  else if (isTablet)
                    Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _rankCard()),
                            const SizedBox(width: 16),
                            Expanded(child: _weakAreaCard()),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _mentorCard(),
                      ],
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Column(
                            children: [
                              _rankCard(),
                              const SizedBox(height: 14),
                              _mentorCard(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(flex: 3, child: _weakAreaCard()),
                      ],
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

  // ── Hero: dark navy gradient with score + accuracy ring ──
  Widget _topCard(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 30),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.navyDark, AppColors.navy],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadii.xl),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.25),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: isMobile
          ? Column(
              children: [
                _topLeft(isMobile),
                const SizedBox(height: 22),
                _accuracyCircle(isMobile),
              ],
            )
          : Row(
              children: [
                Expanded(child: _topLeft(isMobile)),
                const SizedBox(width: 30),
                _accuracyCircle(isMobile),
              ],
            ),
    );
  }

  Widget _topLeft(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'FINAL RESULT',
          style: GoogleFonts.dmMono(
            color: Colors.white.withValues(alpha: 0.55),
            fontSize: 11,
            letterSpacing: 2,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${result.score}',
              style: GoogleFonts.playfairDisplay(
                fontSize: isMobile ? 48 : 60,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                ' / ${result.total}',
                style: GoogleFonts.outfit(
                  fontSize: isMobile ? 22 : 26,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Keep pushing! You can improve 🚀',
          style: GoogleFonts.outfit(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _miniStat('Attempted', '${result.total}/${result.total}'),
            _miniStat('Correct', '${result.score}'),
          ],
        ),
      ],
    );
  }

  Widget _accuracyCircle(bool isMobile) {
    final boxSize = isMobile ? 130.0 : 160.0;
    final progressSize = isMobile ? 110.0 : 140.0;
    return SizedBox(
      width: boxSize,
      height: boxSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: progressSize,
            height: progressSize,
            child: CircularProgressIndicator(
              strokeWidth: 10,
              value: result.accuracy / 100,
              backgroundColor: Colors.white.withValues(alpha: 0.18),
              valueColor: const AlwaysStoppedAnimation(Colors.white),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${result.accuracy}%',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white,
                  fontSize: isMobile ? 26 : 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                'ACCURACY',
                style: GoogleFonts.dmMono(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 10,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(String title, String value) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: GoogleFonts.dmMono(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  // ── Rank card ──
  Widget _rankCard() {
    return _whiteCard(
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Color(0xFFF59E0B),
              size: 32,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'AIR #${result.rank}',
            style: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.w900,
              fontSize: 28,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'You performed better than ${result.percentile}% students this week.',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: AppColors.gray,
              height: 1.55,
              fontSize: 13.5,
            ),
          ),
        ],
      ),
    );
  }

  // ── AI mentor card ──
  Widget _mentorCard() {
    return _whiteCard(
      color: AppColors.iconBgNavy,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: const Icon(
                  Icons.psychology_outlined,
                  color: AppColors.navy,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'AI Mentor Insight',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...result.mentorAdvice.map(
            (advice) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 7),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.navy,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      advice,
                      style: GoogleFonts.outfit(
                        color: AppColors.navy,
                        height: 1.6,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Weak areas card ──
  Widget _weakAreaCard() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.iconBgRed,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.red,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Weak Areas',
                style: GoogleFonts.playfairDisplay(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...result.weakAreas.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: AppColors.iconBgRed,
                borderRadius: BorderRadius.circular(AppRadii.md),
                border: Border.all(
                  color: AppColors.red.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      e,
                      style: GoogleFonts.outfit(
                        color: AppColors.navy,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _whiteCard({required Widget child, Color color = Colors.white}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: child,
    );
  }
}
