// Question card — V6 design.
//
// White card with rounded border, a red "Q{n}" pill in the header row,
// the question text, and the option tiles below.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/presentation/screens/exam/widgets/option_tile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.index,
    required this.question,
    required this.options,
    required this.selected,
    required this.onSelect,
    required this.isLast,
  });

  final int index;
  final String question;
  final Map options;
  final String? selected;
  final Function(String) onSelect;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.red,
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                ),
                child: Text(
                  'Q${index + 1}',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  question,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink,
                    height: 1.55,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...options.entries.map((e) {
            final isSelected = selected == e.key;
            return OptionTile(
              optionKey: e.key,
              optionValue: e.value,
              isSelected: isSelected,
              groupValue: selected,
              onSelect: onSelect,
            );
          }),
        ],
      ),
    );
  }
}
