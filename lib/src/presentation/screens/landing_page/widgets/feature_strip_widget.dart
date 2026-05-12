// Feature strip — V6 design.
//
// Trust-bar style row that sits directly under the hero, listing the four
// signature features + the academy badge. White-on-cream with a brand
// green check icon, navy "academy" pill chip.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FeatureStrip extends StatelessWidget {
  const FeatureStrip({super.key});

  static const List<FeatureItem> features = [
    FeatureItem(text: 'Free Diagnostic Test'),
    FeatureItem(text: 'AI-Powered Rank Engine'),
    FeatureItem(text: 'Built-in Calm Corner'),
    FeatureItem(text: 'AI + Real Performance Tracking'),
  ];

  static const FeatureItem academy = FeatureItem(
    text: 'Red Cross Academy · Kottayam',
    isAcademy: true,
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;
        return Container(
          width: double.infinity,
          color: AppColors.cream,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            children: [
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 32,
                runSpacing: 12,
                children: features
                    .map(
                      (e) => SizedBox(
                        width: isMobile ? constraints.maxWidth / 2 - 30 : null,
                        child: _StripItem(item: e),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 14),
              _StripItem(item: academy),
            ],
          ),
        );
      },
    );
  }
}

class FeatureItem {
  final String text;
  final bool isAcademy;
  const FeatureItem({required this.text, this.isAcademy = false});
}

class _StripItem extends StatelessWidget {
  final FeatureItem item;
  const _StripItem({required this.item});

  @override
  Widget build(BuildContext context) {
    final color = item.isAcademy ? AppColors.navy : AppColors.green;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          item.isAcademy ? Icons.account_balance : Icons.check_rounded,
          size: 18,
          color: color,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            item.text,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.navy,
            ),
          ),
        ),
      ],
    );
  }
}
