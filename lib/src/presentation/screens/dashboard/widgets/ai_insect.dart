// AI Insights widget — V6 .as-ai-card design.
//
// Section header (psychology icon + Playfair title), followed by a list
// of insight cards (icon tile + title + selectively-bold message).
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InsightItem {
  final String title;
  final String message;
  final List<String> boldWords;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const InsightItem({
    required this.title,
    required this.message,
    required this.boldWords,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });
}

class AIInsightsWidget extends StatelessWidget {
  /// Real mentor advice from `/analytics/dashboard`. When non-empty, each
  /// string becomes its own insight card (cycling through navy / red /
  /// green palette icons). When empty (e.g. dashboard not yet fetched),
  /// the widget falls back to the demo set below so the screen never
  /// looks broken.
  final List<String> advice;

  const AIInsightsWidget({super.key, this.advice = const <String>[]});

  static const _fallbackPalette = <(IconData, Color, Color)>[
    (Icons.error_outline_rounded, AppColors.red, Color(0xFFFEE2E2)),
    (Icons.push_pin_rounded, AppColors.navy, Color(0xFFE0E7FF)),
    (Icons.check_circle_rounded, AppColors.green, Color(0xFFD1FAE5)),
  ];

  static const List<InsightItem> _insights = [
    InsightItem(
      title: 'Accuracy Alert',
      message:
          'Your accuracy needs improvement in Mechanics. Focus on clarifying fundamental NCERT concepts.',
      boldWords: ['accuracy', 'Mechanics'],
      icon: Icons.error_outline_rounded,
      iconColor: AppColors.red,
      iconBgColor: Color(0xFFFEE2E2),
    ),
    InsightItem(
      title: 'Daily Revision',
      message:
          'Revise Organic Chemistry naming reactions daily for better retention during long tests.',
      boldWords: ['Organic', 'Chemistry', 'daily'],
      icon: Icons.push_pin_rounded,
      iconColor: AppColors.navy,
      iconBgColor: Color(0xFFE0E7FF),
    ),
    InsightItem(
      title: 'Time Management',
      message:
          'Practice time-bound tests for Biology section to save more time for complex Physics problems.',
      boldWords: ['time-bound', 'Biology', 'Physics'],
      icon: Icons.check_circle_rounded,
      iconColor: AppColors.green,
      iconBgColor: Color(0xFFD1FAE5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Build the list of insight cards: prefer real backend mentor_advice
    // (one card per string, palette-cycled icon), otherwise fall back to
    // the curated demo set.
    final realCards = advice.asMap().entries.map((e) {
      final palette = _fallbackPalette[e.key % _fallbackPalette.length];
      return InsightItem(
        title: 'AI Mentor',
        message: e.value,
        boldWords: const [],
        icon: palette.$1,
        iconColor: palette.$2,
        iconBgColor: palette.$3,
      );
    }).toList();

    final cards = realCards.isNotEmpty ? realCards : _insights;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.iconBgNavy,
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              child: const Icon(
                Icons.psychology_outlined,
                color: AppColors.navy,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'AI Insights',
              style: GoogleFonts.playfairDisplay(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...cards.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _InsightCard(item: item),
          ),
        ),
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  final InsightItem item;
  const _InsightCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: item.iconBgColor,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 5),
                _StyledMessage(
                  message: item.message,
                  boldWords: item.boldWords,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StyledMessage extends StatelessWidget {
  final String message;
  final List<String> boldWords;
  const _StyledMessage({required this.message, required this.boldWords});

  @override
  Widget build(BuildContext context) {
    final words = message.split(' ');
    final spans = <TextSpan>[];
    for (int i = 0; i < words.length; i++) {
      final word = words[i];
      final isBold = boldWords.any(
        (b) => word.toLowerCase().contains(b.toLowerCase()),
      );
      spans.add(
        TextSpan(
          text: i < words.length - 1 ? '$word ' : word,
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: AppColors.gray,
            height: 1.55,
          ),
        ),
      );
    }
    return RichText(text: TextSpan(children: spans));
  }
}
