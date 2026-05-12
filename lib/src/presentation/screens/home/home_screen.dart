import 'package:empowered_ai/src/core/config/theme/app_theme.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/screens/courses/courses.dart';
import 'package:empowered_ai/src/presentation/screens/dashboard/dashboard.dart';
import 'package:empowered_ai/src/presentation/screens/exam_card/exam_card.dart';
import 'package:empowered_ai/src/presentation/screens/home/widgets/app_drawer.dart';
import 'package:empowered_ai/src/presentation/screens/home/widgets/topappbar.dart';
import 'package:empowered_ai/src/presentation/screens/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(HomeController());

    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: Colors.white,

      drawer: isDesktop ? null : const AppDrawer(),

      appBar: isDesktop
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: AppBar(
                backgroundColor: AppColors.navyDark,
                elevation: 0,

                leading: Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),

                title: Obx(() {
                  final titles = ["Home", "Dashboard", "Exams", "Profile"];
                  final title = titles[ctrl.currentIndex.value];

                  return Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'E',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EmpowerED',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            title,
                            style: GoogleFonts.dmMono(
                              fontSize: 10,
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF8B9CC4),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                }),

                actions: [
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 4),
                ],
              ),
            ),

      body: Row(
        children: [
          if (isDesktop) const ResponsiveTopBar(),

          Expanded(
            child: Obx(
              () => IndexedStack(
                index: ctrl.currentIndex.value,
                children: [
                  Courses(),
                  const DashboardScreen(),
                  ExamCard(),
                  Profile(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
