// Single MCQ option row — V6 design.
//
// Selected state uses brand red (border + bg tint + filled radio dot).
// Tapping triggers haptic feedback then onSelect.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.optionKey,
    required this.optionValue,
    required this.isSelected,
    required this.groupValue,
    required this.onSelect,
  });

  final String optionKey;
  final String optionValue;
  final bool isSelected;
  final String? groupValue;
  final Function(String) onSelect;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onSelect(optionKey);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.red.withValues(alpha: 0.06)
              : Colors.white,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: isSelected
                ? AppColors.red.withValues(alpha: 0.35)
                : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.red : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? AppColors.red
                      : AppColors.borderStrong,
                  width: 1.6,
                ),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(
                        Icons.circle,
                        size: 7,
                        color: Colors.white,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 14),
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.red.withValues(alpha: 0.12)
                    : AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              alignment: Alignment.center,
              child: Text(
                optionKey,
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? AppColors.red : AppColors.gray,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                optionValue.toString(),
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: isSelected ? AppColors.ink : AppColors.gray,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w400,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
