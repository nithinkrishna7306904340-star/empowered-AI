import 'dart:developer';

import 'dart:ui';

import 'package:empowered_ai/src/data/repositories/Auth/auth_repoImpl.dart';
import 'package:empowered_ai/src/data/services/storage_services/storage_services.dart';
import 'package:empowered_ai/src/domain/repositories/AuthRepo/auth_repo.dart';
import 'package:empowered_ai/src/presentation/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

/// Forgot-password sub-steps
enum ForgotStep { none, enterEmail, enterOtp }

class AuthController extends GetxController {
  final AuthRepo _authrepo = AuthRepoImpl();

  var isLoading = false.obs;
  var isLogin = true.obs;
  var isOtpStep = false.obs;

  /// FORGOT PASSWORD STATE
  var forgotStep = ForgotStep.none.obs;

  /// TEMP STORE USER DATA DURING OTP FLOW
  String tempName = "";
  String tempEmail = "";
  String tempMobile = "";
  String tempPassword = "";

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty) return;

      isLoading.value = true;

      final res = await _authrepo.login(email: email, passwd: password);

      res.fold(
        (l) {
          _showToast(l.message);
        },
        (R) async {
          await StorageService.saveTokens(
            accessToken: R['access_token'],
            refreshToken: R['refresh_token'],
          );

          Get.offAll(() => HomeScreen());
        },
      );
    } catch (e) {
      log("error:$e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> requestOtp({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    try {
      if (name.trim().isEmpty ||
          email.trim().isEmpty ||
          password.trim().isEmpty) {
        return;
      }

      isLoading.value = true;

      final res = await _authrepo.sendOtp(
        fullName: name,
        email: email,
        passwrd: password,
      );

      res.fold(
        (l) {
          _showToast(l.message);
        },
        (R) {
          isOtpStep.value = true;
        },
      );
    } catch (e) {
      log("💥 Error in registeruser():$e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp({required String otp, required String email}) async {
    try {
      if (otp.trim().isEmpty && email.trim().isEmpty) return;
      isLoading.value = true;

      final res = await _authrepo.verifyOtp(email: email, otp: otp);

      res.fold(
        (l) {
          _showToast(l.message);
        },
        (R) async {
          await StorageService.saveTokens(
            accessToken: R['accessToken'],
            refreshToken: R['refreshToken'],
          );

          Get.offAll(() => HomeScreen());
        },
      );
    } catch (e) {
      log("💥 Error in verifyOtp():$e");
    } finally {
      isLoading.value = false;
    }
  }

  void openForgotPassword() {
    forgotStep.value = ForgotStep.enterEmail;
  }

  void closeForgotPassword() {
    forgotStep.value = ForgotStep.none;
  }

  Future<void> forgotpassword({required String email}) async {
    try {
      if (email.trim().isEmpty) return;

      isLoading.value = true;

      final res = await _authrepo.forgotpassword(email: email);

      res.fold(
        (l) {
          _showToast(l.message);
        },
        (R) {
          forgotStep.value = ForgotStep.enterOtp;
        },
      );
    } catch (e) {
      log("💥 Error in forgotpassword():$e");
    } finally {
      isLoading.value = false;
    }
  }

  void verifyNewPassword({
    required String newpasswrd,
    required String otp,
    required String email,
  }) async {
    try {
      if (otp.trim().isEmpty ||
          newpasswrd.trim().isEmpty ||
          email.trim().isEmpty) {
        return;
      }

      isLoading.value = true;

      final res = await _authrepo.verifynewpassword(
        email: email,
        otp: otp,
        password: newpasswrd,
      );

      res.fold(
        (l) {
          _showToast(l.message);
        },
        (R) {
          forgotStep.value = ForgotStep.none;
          switchTab(true);
          _showToast('Password reset successful. Please login.');
        },
      );
    } catch (e) {
      log("💥 Error in verifyNewPassword():$e");
    } finally {
      isLoading.value = false;
    }
  }

  void switchTab(bool value) {
    isLogin.value = value;
  }

  void _showToast(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 3,
      backgroundColor: const Color(0xFF010029),
      textColor: Colors.white,
      fontSize: 14.0,
      webPosition: "center",
      webBgColor: "#010029",
      webShowClose: true,
    );
  }
}
