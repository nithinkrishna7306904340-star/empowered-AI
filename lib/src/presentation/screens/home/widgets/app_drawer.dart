import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _kAccent = Color(0xFFE8303A);
const _kBg = Color(0xFF010029);
const _kTextPrimary = Colors.white;
const _kTextMuted = Color(0xFF8B9CC4);
const _kNavBgHover = Color(0xFF243156);

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();

    return Drawer(
      backgroundColor: _kBg,
      child: SafeArea(
        child: Column(
          children: [
            // ✅ HEADER (FIXED)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _kAccent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),

                  // 🔥 FIX: use Expanded instead of width: infinity
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "EmpowerED",
                          style: TextStyle(
                            color: _kTextPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 2),
                        Text(
                          "RED CROSS ACADEMY",
                          style: TextStyle(
                            color: _kTextMuted,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Divider(color: Color(0xFF2D3F6B), height: 1),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Obx(
                      () => DrawerMenuItem(
                        icon: Icons.home,
                        label: "Home",
                        isActive: ctrl.currentIndex.value == 0,
                        onTap: () {
                          ctrl.currentIndex.value = 0;
                          Get.back();
                        },
                      ),
                    ),
                    Obx(
                      () => DrawerMenuItem(
                        icon: Icons.assignment,
                        label: "Dashboard",
                        isActive: ctrl.currentIndex.value == 1,
                        onTap: () {
                          ctrl.currentIndex.value = 1;
                          Get.back();
                        },
                      ),
                    ),
                    Obx(
                      () => DrawerMenuItem(
                        icon: Icons.quiz,
                        label: "Exams",
                        isActive: ctrl.currentIndex.value == 2,
                        onTap: () {
                          ctrl.currentIndex.value = 2;
                          Get.back();
                        },
                      ),
                    ),
                    Obx(
                      () => DrawerMenuItem(
                        icon: Icons.self_improvement_rounded,
                        label: "Calm Corner",
                        isActive: ctrl.currentIndex.value == 3,
                        onTap: () {
                          ctrl.currentIndex.value = 3;
                          Get.back();
                        },
                      ),
                    ),
                    Obx(
                      () => DrawerMenuItem(
                        icon: Icons.person,
                        label: "Profile",
                        isActive: ctrl.currentIndex.value == 4,
                        onTap: () {
                          ctrl.currentIndex.value = 4;
                          Get.back();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerMenuItem extends StatelessWidget {
  const DrawerMenuItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          hoverColor: _kNavBgHover,
          splashColor: _kAccent.withValues(alpha: 0.15),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity, // 🔥 important for drawer
            decoration: BoxDecoration(
              color: isActive ? _kNavBgHover : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: isActive
                  ? Border.all(color: _kAccent.withValues(alpha: 0.25), width: 1)
                  : null,
            ),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Active indicator
                Positioned(
                  left: 0,
                  top: 8,
                  bottom: 8,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 3,
                    decoration: BoxDecoration(
                      color: isActive ? _kAccent : Colors.transparent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 12,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: 20,
                        color: isActive ? _kAccent : _kTextMuted,
                      ),
                      const SizedBox(width: 12),

                      // 🔥 Always visible in drawer
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            color: isActive ? _kTextPrimary : _kTextMuted,
                            fontSize: 13,
                            fontWeight: isActive
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
