// core/theme/app_theme.dart
//
// Central design tokens for the EmpowerED V6 design system.
// Every screen and widget should reference these constants — no hardcoded
// hex colors, paddings, or radii in screen code.
import 'package:flutter/material.dart';

/// V6 brand colors. These match the V6 HTML design system tokens
/// (--navy, --red, --green, --cream, --light) and the V6-post-login
/// Flutter palette (--pl-navy, --pl-red).
class AppColors {
  // ── Brand ──
  static const red = Color(0xFFD72638);
  static const redDark = Color(0xFFA81E2C);
  static const navy = Color(0xFF1A2B4A);
  static const navyMid = Color(0xFF2C4A7C);
  static const navyDark = Color(0xFF010029); // post-login topbar / Razorpay theme
  static const green = Color(0xFF2D9D78);
  static const greenLight = Color(0xFF5EE8B8);
  static const cream = Color(0xFFFDF8F4);
  static const light = Color(0xFFF3F4F6);

  // ── Neutrals ──
  static const ink = Color(0xFF0A0F1A);
  static const gray = Color(0xFF6B7280);
  static const grayMuted = Color(0xFF7C8590);
  static const border = Color(0xFFE5E7EB);
  static const borderStrong = Color(0xFFD1D5DB);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF8F9FA);

  // ── Tinted backgrounds for subject chips (V6 .cc-tag-*) ──
  static const tagBgBio = Color(0x122D9D78); // green @ 7%
  static const tagBgPhy = Color(0x121A2B4A); // navy @ 7%
  static const tagBgChe = Color(0x12D72638); // red @ 7%

  // ── Subtle backgrounds for cc-icon tints (V6 .cc-icon-*) ──
  static const iconBgNavy = Color(0x121A2B4A);
  static const iconBgRed = Color(0x12D72638);
  static const iconBgGreen = Color(0x122D9D78);
}

/// V6 typography scale. Use these instead of inline GoogleFonts calls so
/// font weights/sizes stay consistent across screens.
class AppRadii {
  static const sm = 7.0;   // small buttons (V6 .cc-enroll-btn)
  static const md = 10.0;  // icon tiles
  static const lg = 14.0;  // course card (V6 .course-card)
  static const xl = 18.0;  // flagship card (V6 .flagship-card)
  static const xxl = 20.0; // post-login cards (V6 .cs-card)
  static const pill = 999.0;
}

class AppShadows {
  static const sm = [
    BoxShadow(color: Color(0x14000000), blurRadius: 4, offset: Offset(0, 1)),
  ];
  static const md = [
    BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4)),
  ];
  static const lg = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8)),
  ];
  static const card = [
    BoxShadow(color: Color(0x08000000), blurRadius: 24, offset: Offset(0, 8)),
    BoxShadow(color: Color(0x05000000), blurRadius: 4, offset: Offset(0, 1)),
  ];
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Outfit',
    scaffoldBackgroundColor: Colors.white,
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.bold,
        color: AppColors.navy,
      ),
      bodyMedium: TextStyle(fontSize: 16, color: Colors.grey),
    ),
  );
}
