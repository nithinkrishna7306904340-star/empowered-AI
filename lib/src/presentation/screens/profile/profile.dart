import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/controller/onBoardingcontroller/onBoardingcontroller.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/logoout.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/profile_header.dart';
import 'package:empowered_ai/src/presentation/screens/profile/widgets/profile_info_card.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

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

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 24),

                    /// 🔹 HEADER
                    ProfileHeaderCard(
                      name: user.name,
                      email: user.email,
                      testsTaken: user.testsTaken.toString(),
                      avgScore: user.averageScore.toString(),
                      globalRank: "#${user.rank}",
                    ),

                    const SizedBox(height: 16),

                    /// 🔹 PERSONAL INFO
                    PersonalInfoCard(
                      fullName: user.name,
                      email: user.email,
                      phone: user.phoneNumber ?? "-",
                      dob: user.dateOfBirth ?? "-",
                      gender: user.gender ?? "-",
                    ),

                    const SizedBox(height: 24),

                    LogoutSessionCard(
                      onLogout: () {
                        appctrl.logout();
                      },
                    ),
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
