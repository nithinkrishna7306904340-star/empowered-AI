// Edit Profile bottom sheet — V6 design.
//
// Opened by tapping the red pencil overlay on the avatar in
// ProfileHeaderCard. Lets the user pick an avatar emoji and fill in
// the personal info fields (name, phone, DOB, gender). Saves to
// ProfilePrefs (shared_preferences) and returns true on save so the
// caller can refresh.
import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/data/services/profile_prefs/profile_prefs.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditProfileSheet extends StatefulWidget {
  final String currentAvatar;
  final String currentName;
  final String currentPhone;
  final String currentDob;
  final String currentGender;

  const EditProfileSheet({
    super.key,
    required this.currentAvatar,
    required this.currentName,
    required this.currentPhone,
    required this.currentDob,
    required this.currentGender,
  });

  /// Opens the sheet and returns `true` if the user saved changes.
  static Future<bool> show(
    BuildContext context, {
    required String avatar,
    required String name,
    required String phone,
    required String dob,
    required String gender,
  }) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EditProfileSheet(
        currentAvatar: avatar,
        currentName: name,
        currentPhone: phone,
        currentDob: dob,
        currentGender: gender,
      ),
    );
    return result ?? false;
  }

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  late String _avatar;
  late TextEditingController _nameCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _dobCtrl;
  String? _gender;
  bool _saving = false;

  static const _genderOptions = <String>['Male', 'Female', 'Other'];

  @override
  void initState() {
    super.initState();
    _avatar = widget.currentAvatar;
    _nameCtrl = TextEditingController(
      text: widget.currentName == '-' ? '' : widget.currentName,
    );
    _phoneCtrl = TextEditingController(
      text: widget.currentPhone == '-' ? '' : widget.currentPhone,
    );
    _dobCtrl = TextEditingController(
      text: widget.currentDob == '-' ? '' : widget.currentDob,
    );
    final g = widget.currentGender;
    _gender = (g == '-' || g.isEmpty) ? null : g;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final initial = DateTime.tryParse(_dobCtrl.text) ?? DateTime(2002, 1, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.red,
            onPrimary: Colors.white,
            onSurface: AppColors.navy,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      _dobCtrl.text =
          '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await ProfilePrefs.save(
      avatar: _avatar,
      name: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      dob: _dobCtrl.text.trim(),
      gender: _gender ?? '',
    );
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadii.xxl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    const SizedBox(height: 20),
                    _avatarSection(),
                    const SizedBox(height: 22),
                    _fieldLabel('Full Name'),
                    _input(_nameCtrl, 'Your name'),
                    const SizedBox(height: 14),
                    _fieldLabel('Phone Number'),
                    _input(
                      _phoneCtrl,
                      '+91 98765 43210',
                      keyboard: TextInputType.phone,
                    ),
                    const SizedBox(height: 14),
                    _fieldLabel('Date of Birth'),
                    GestureDetector(
                      onTap: _pickDob,
                      child: AbsorbPointer(
                        child: _input(_dobCtrl, 'YYYY-MM-DD'),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _fieldLabel('Gender'),
                    _genderRow(),
                    const SizedBox(height: 24),
                    _saveButton(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Text(
          'Edit Profile',
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: AppColors.ink,
          ),
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.gray),
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }

  Widget _avatarSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CHOOSE AVATAR',
          style: GoogleFonts.dmMono(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.4,
            color: AppColors.grayMuted,
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.iconBgNavy,
              border: Border.all(color: AppColors.red, width: 3),
              boxShadow: [
                BoxShadow(
                  color: AppColors.red.withValues(alpha: 0.2),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(_avatar, style: const TextStyle(fontSize: 44)),
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: ProfilePrefs.avatars.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 6,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemBuilder: (_, i) {
            final emoji = ProfilePrefs.avatars[i];
            final isSelected = emoji == _avatar;
            return GestureDetector(
              onTap: () => setState(() => _avatar = emoji),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.red.withValues(alpha: 0.08)
                      : AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(
                    color: isSelected ? AppColors.red : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(emoji, style: const TextStyle(fontSize: 24)),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.dmMono(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.2,
          color: AppColors.grayMuted,
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController c,
    String hint, {
    TextInputType? keyboard,
  }) {
    return TextField(
      controller: c,
      keyboardType: keyboard,
      style: GoogleFonts.outfit(fontSize: 14, color: AppColors.navy),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.outfit(fontSize: 14, color: AppColors.gray),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        filled: true,
        fillColor: AppColors.surfaceMuted,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: const BorderSide(color: AppColors.red, width: 1.5),
        ),
      ),
    );
  }

  Widget _genderRow() {
    return Row(
      children: _genderOptions.map((g) {
        final isSelected = _gender == g;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _gender = g),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.red.withValues(alpha: 0.08)
                      : AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                  border: Border.all(
                    color: isSelected ? AppColors.red : AppColors.border,
                    width: isSelected ? 1.5 : 1,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  g,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? AppColors.red : AppColors.navy,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _saveButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _saving ? null : _save,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          disabledBackgroundColor: AppColors.red.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          elevation: 0,
        ),
        child: _saving
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                'Save Changes →',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
