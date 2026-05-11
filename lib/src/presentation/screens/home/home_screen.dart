import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:empowered_ai/src/presentation/screens/courses/courses.dart';
import 'package:empowered_ai/src/presentation/screens/dashboard/dashboard.dart';
import 'package:empowered_ai/src/presentation/screens/exam_card/exam_card.dart';
import 'package:empowered_ai/src/presentation/screens/home/widgets/app_drawer.dart';
import 'package:empowered_ai/src/presentation/screens/home/widgets/topappbar.dart';
import 'package:empowered_ai/src/presentation/screens/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
                backgroundColor: const Color(0xFF010029),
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
                      // Logo
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8303A),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Texts
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "EmpowerED",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF8B9CC4),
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
