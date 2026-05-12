// Topic accuracy breakdown — V6 design.
//
// Consumes `topic_details` from /analytics/dashboard. Each entry can
// look like { "topic": "Mechanics", "attempted": 10, "correct": 6,
// "accuracy": 0.6 } — we accept either decimal (0-1) or percentage
// (0-100) for accuracy, and gracefully fall back on missing fields.
//
// Renders the topic name + an accuracy bar in a color tier (green
// strong, navy ok, red weak) plus the raw correct/attempted count.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopicDetailsCard extends StatelessWidget {
  final List<Map<String, dynamic>> topics;
  const TopicDetailsCard({super.key, required this.topics});

  String _topicName(Map<String, dynamic> t) {
    final raw = (t['topic'] ?? t['name'] ?? t['title'] ?? '').toString();
    if (raw.isEmpty) return '—';
    return raw
        .replaceAll('_', ' ')
        .split(' ')
        .map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  /// Returns accuracy as a 0-1 fraction regardless of backend format.
  double _accuracyFraction(Map<String, dynamic> t) {
    final a = t['accuracy'];
    if (a is num) {
      final v = a > 1 ? a / 100.0 : a.toDouble();
      return v.clamp(0.0, 1.0).toDouble();
    }
    final attempted = (t['attempted'] as num?)?.toInt() ?? 0;
    final correct = (t['correct'] as num?)?.toInt() ?? 0;
    if (attempted == 0) return 0;
    return (correct / attempted).clamp(0.0, 1.0).toDouble();
  }

  Color _barColor(double frac) {
    if (frac >= 0.7) return AppColors.green;
    if (frac >= 0.4) return AppColors.navy;
    return AppColors.red;
  }

  @override
  Widget build(BuildContext context) {
    if (topics.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.iconBgGreen,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: const Icon(
                  Icons.donut_small_rounded,
                  color: AppColors.green,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Topic Breakdown',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...topics.map((t) {
            final name = _topicName(t);
            final frac = _accuracyFraction(t);
            final attempted = (t['attempted'] as num?)?.toInt();
            final correct = (t['correct'] as num?)?.toInt();
            final pct = (frac * 100).round();
            final color = _barColor(frac);

            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: GoogleFonts.outfit(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                      Text(
                        '$pct%',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Stack(
                      children: [
                        Container(
                          height: 8,
                          color: AppColors.surfaceMuted,
                        ),
                        FractionallySizedBox(
                          widthFactor: frac,
                          child: Container(
                            height: 8,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [color.withValues(alpha: 0.7), color],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (attempted != null && correct != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      '$correct correct of $attempted attempted',
                      style: GoogleFonts.outfit(
                        fontSize: 11.5,
                        color: AppColors.grayMuted,
                      ),
                    ),
                  ],
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
