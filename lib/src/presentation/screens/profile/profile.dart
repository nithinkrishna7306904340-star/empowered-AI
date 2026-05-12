// Profile tab — V6 layout.
//
// Loads the user from HomeController and merges any local profile
// overrides from ProfilePrefs (avatar + personal-info fields the user
// edited via the bottom sheet). Local values take precedence so fresh
// signups can fill in their info even before the backend returns it.
import 'package:empowered_ai/src/data/services/profile_prefs/profile_prefs.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/controller/onBoardingcontroller/onBoardingcontroller.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/edit_profile_sheet.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/logoout.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/profile_header.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/profile_info_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String _avatar = ProfilePrefs.defaultAvatar;
  String? _localName;
  String? _localPhone;
  String? _localDob;
  String? _localGender;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final avatar = await ProfilePrefs.getAvatar();
    final overrides = await ProfilePrefs.getOverrides();
    if (!mounted) return;
    setState(() {
      _avatar = avatar;
      _localName = overrides['name'];
      _localPhone = overrides['phone'];
      _localDob = overrides['dob'];
      _localGender = overrides['gender'];
    });
  }

  Future<void> _openEditSheet({
    required String name,
    required String phone,
    required String dob,
    required String gender,
  }) async {
    final saved = await EditProfileSheet.show(
      context,
      avatar: _avatar,
      name: name,
      phone: phone,
      dob: dob,
      gender: gender,
    );
    if (saved) await _loadPrefs();
  }

  String _pick(String? local, String? remote) {
    if (local != null && local.isNotEmpty) return local;
    if (remote != null && remote.isNotEmpty) return remote;
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();
    final appctrl = Get.find<LandingPageController>();

    return Container(
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Obx(() {
            final user = ctrl.user.value;
            if (user == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final displayName = _pick(_localName, user.name);
            final displayEmail = user.email.isNotEmpty ? user.email : '-';
            final displayPhone = _pick(_localPhone, user.phoneNumber);
            final displayDob = _pick(_localDob, user.dateOfBirth);
            final displayGender = _pick(_localGender, user.gender);

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 24),
                    ProfileHeaderCard(
                      name: displayName,
                      email: displayEmail,
                      testsTaken: user.testsTaken.toString(),
                      avgScore: user.averageScore.toString(),
                      globalRank: '#${user.rank}',
                      avatar: _avatar,
                      onEdit: () => _openEditSheet(
                        name: displayName,
                        phone: displayPhone,
                        dob: displayDob,
                        gender: displayGender,
                      ),
                    ),
                    const SizedBox(height: 16),
                    PersonalInfoCard(
                      fullName: displayName,
                      email: displayEmail,
                      phone: displayPhone,
                      dob: displayDob,
                      gender: displayGender,
                      targetExam: user.targetExam,
                      level: user.level,
                      preferredSubjects: user.preferredSubjects,
                      studyGoal: user.studyGoal,
                    ),
                    const SizedBox(height: 24),
                    LogoutSessionCard(onLogout: appctrl.logout),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
