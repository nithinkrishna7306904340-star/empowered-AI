import 'dart:developer';

import 'package:empowered_ai/src/data/services/storage_services/storage_services.dart';
import 'package:empowered_ai/src/presentation/screens/home/home_screen.dart';
import 'package:empowered_ai/src/presentation/screens/landing_page/landing_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class LandingPageController extends GetxController {
  var selectedTab = 0.obs;
  RxnString acctoken = RxnString();
  RxnString refreshtoken = RxnString();

  void changeTab(int index) {
    selectedTab.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigate();
    });
  }

  Future<void> navigate() async {
    try {
      acctoken.value = await StorageService.getAccessToken();
      refreshtoken.value = await StorageService.getRefreshToken();
      if (acctoken.value != null && refreshtoken.value != null) {
        Get.offAll(() => HomeScreen());
      } else {
        log("token is empty need to login");
      }
    } catch (e) {
      log("💥 Error in navigate():$e");
    }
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
      } else {
        log("scroll get's null");
      }
    } catch (e) {
      log("💥 Error in scrollToSection():$e");
    }
  }

  void logout() async {
    try {
      EasyLoading.show();
      await Future.delayed(Duration(seconds: 3));
      await StorageService.clear();
      Get.offAll(() => LandingPage());
    } catch (e) {
      EasyLoading.dismiss();
      log("⚠️ Error in logout():$e");
    } finally {
      EasyLoading.dismiss();
    }
  }
}
