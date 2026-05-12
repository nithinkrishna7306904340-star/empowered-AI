// Personal info card — V6 design.
//
// Section title + read-only field rows. Each field is rendered as a label
// + a soft-gray pill containing the value.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PersonalInfoCard extends StatelessWidget {
  final String fullName;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  // Optional onboarding fields from /profile/me — shown only if backend
  // populates them. Each is null until an onboarding flow collects them.
  final String? targetExam;
  final String? level;
  final List<String>? preferredSubjects;
  final String? studyGoal;

  const PersonalInfoCard({
    super.key,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    this.targetExam,
    this.level,
    this.preferredSubjects,
    this.studyGoal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.iconBgNavy,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.person_outline_rounded,
                  size: 16,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Personal Information',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _infoField('Full Name', fullName),
          _infoField('Email Address', email),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _infoField('Phone', phone)),
              const SizedBox(width: 10),
              Expanded(child: _infoField('DOB', dob)),
            ],
          ),
          _infoField('Gender', gender),
          if ((targetExam ?? '').isNotEmpty)
            _infoField('Target Exam', targetExam!),
          if ((level ?? '').isNotEmpty) _infoField('Level', level!),
          if (preferredSubjects != null && preferredSubjects!.isNotEmpty)
            _infoField(
              'Preferred Subjects',
              preferredSubjects!.join(', '),
            ),
          if ((studyGoal ?? '').isNotEmpty)
            _infoField('Study Goal', studyGoal!),
        ],
      ),
    );
  }

  Widget _infoField(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: GoogleFonts.dmMono(
              fontSize: 10,
              color: AppColors.grayMuted,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(AppRadii.sm),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Text(
              value,
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
