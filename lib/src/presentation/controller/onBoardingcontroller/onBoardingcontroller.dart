import 'dart:developer';

import 'package:empowered_ai/src/data/services/profile_prefs/profile_prefs.dart';
import 'package:empowered_ai/src/data/services/storage_services/storage_services.dart';
import 'package:empowered_ai/src/presentation/screens/home/home_screen.dart';
import 'package:empowered_ai/src/presentation/screens/landing_page/landing_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class LandingPageController extends GetxController {
  var selectedTab = 0.obs;

  RxnString accessToken = RxnString();
  RxnString refreshToken = RxnString();

  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();

    checkLogin();
  }

  Future<void> checkLogin() async {
    try {
      isLoading.value = true;

      accessToken.value = await StorageService.getAccessToken();
      refreshToken.value = await StorageService.getRefreshToken();

      await Future.delayed(const Duration(milliseconds: 300));

      if (accessToken.value != null &&
          accessToken.value!.isNotEmpty &&
          refreshToken.value != null &&
          refreshToken.value!.isNotEmpty) {
        Get.offAll(() => HomeScreen());
      } else {
        Get.offAll(() => LandingPage());
      }
    } catch (e) {
      log("💥 Error in checkLogin(): $e");

      Get.offAll(() => LandingPage());
    } finally {
      isLoading.value = false;
    }
  }

  void changeTab(int index) {
    selectedTab.value = index;
  }

  void scrollToSection(GlobalKey key) {
    try {
      final context = key.currentContext;

      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    } catch (e) {
      log("💥 Error in scrollToSection(): $e");
    }
  }

  Future<void> logout() async {
    try {
      EasyLoading.show();

      await StorageService.clear();
      await ProfilePrefs.clear();

      Get.offAll(() => LandingPage());
    } catch (e) {
      log("⚠️ Error in logout(): $e");
    } finally {
      EasyLoading.dismiss();
    }
  }
}
