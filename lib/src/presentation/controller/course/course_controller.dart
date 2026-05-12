import 'dart:async';
import 'dart:developer';

import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:empowered_ai/src/data/repositories/enrol/course_enrol_repoImpl.dart';
import 'package:empowered_ai/src/data/repositories/payments_repo_impl/payments_repo_impl.dart';
import 'package:empowered_ai/src/domain/repositories/enrol/course_enrol_repo.dart';
import 'package:empowered_ai/src/domain/repositories/paymentsRepo/payment_repo.dart';
import 'package:empowered_ai/src/presentation/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class CourseController extends GetxController {
  CourseController({required CourseModel course}) {
    currentCourse = course.obs;
  }

  late final Rx<CourseModel> currentCourse;

  final CourseEnrolRepo _courseEnrol = CourseEnrolRepoimpl();
  final PaymentRepo _paymentRepo = PaymentRepoImpl();

  late Razorpay _razorpay;

  final RxBool enrollLoading = false.obs;
  final RxBool paymentLoading = false.obs;

  CourseModel get course => currentCourse.value;

  @override
  void onInit() {
    super.onInit();

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);

    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);

    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void onClose() {
    _razorpay.clear();
    super.onClose();
  }

  // ---------------------------------------------------------------------------
  // FREE TRIAL ENROLL
  // ---------------------------------------------------------------------------

  Future<void> enrollCourse({required String courseId}) async {
    if (enrollLoading.value) return;

    try {
      enrollLoading.value = true;

      final res = await _courseEnrol.enrolCourse(courseId: courseId);

      res.fold((failure) => throw Exception(failure.message), (data) {
        currentCourse.value = currentCourse.value.copyWith(
          isEnrolled: true,
          trialEndsAt: DateTime.now().add(const Duration(days: 5)),
        );

        _updateHomeCourse();

        _showToast("Free trial activated successfully");
      });
    } catch (e) {
      log("⚠️ enrollCourse error: $e");

      _showToast("Something went wrong");
    } finally {
      enrollLoading.value = false;
    }
  }

  Future<void> purchase({required String courseId}) async {
    if (paymentLoading.value) return;

    try {
      paymentLoading.value = true;

      final res = await _paymentRepo.createPaymentOrder(
        courseId: courseId,
        directPurchase: _isdirectPurchase(),
      );

      await res.fold(
        (failure) async {
          throw Exception(failure.message);
        },
        (data) async {
          if (Get.isDialogOpen ?? false) {
            Get.back();

            await Future.delayed(const Duration(milliseconds: 300));
          }

          await openRazorpayCheckout(
            orderId: data['orderId'].toString(),
            amount: data['amount'] ?? 0,
            courseId: courseId,
            courseTitle: course.title,
            userName: Get.find<HomeController>().user.value!.name,
            userEmail: Get.find<HomeController>().user.value!.email,
            userPhone: Get.find<HomeController>().user.value!.phoneNumber ?? '',
            razorkey: data['key'].toString(),
          );
        },
      );
    } catch (e) {
      paymentLoading.value = false;

      log("💥 purchase error: $e");

      _showToast("Payment failed");
    }
  }

  bool _isdirectPurchase() {
    if (currentCourse.value.isEnrolled) {
      return false;
    } else {
      return true;
    }
  }

  Future<void> openRazorpayCheckout({
    required String orderId,
    required int amount,
    required String courseId,
    required String courseTitle,
    required String userName,
    required String userEmail,
    required String userPhone,
    required String razorkey,
  }) async {
    try {
      final options = {
        'key': razorkey,
        'amount': amount,
        'name': 'Empowered AI',
        'description': courseTitle,
        'order_id': orderId,
        'timeout': 300,
        'prefill': {'contact': userPhone, 'email': userEmail, 'name': userName},
        'theme': {'color': '#010029'},
        'notes': {'course_id': courseId, 'course_title': courseTitle},
        'retry': {'enabled': true, 'max_count': 1},
        'send_sms_hash': true,
        'remember_customer': true,
      };

      _razorpay.open(options);
    } catch (e) {
      paymentLoading.value = false;

      log("💥 Razorpay open error: $e");

      _showToast("Unable to start payment");
    }
  }

  Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
    try {
      log("✅ PAYMENT SUCCESS");

      currentCourse.value = currentCourse.value.copyWith(
        isEnrolled: true,
        paymentStatus: "paid",
      );

      _updateHomeCourse();

      _showToast("Payment successful");
    } catch (e) {
      log("💥 verify payment error: $e");

      _showToast("Payment verification failed");
    } finally {
      paymentLoading.value = false;
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    paymentLoading.value = false;

    log("❌ PAYMENT FAILED");
    log("code: ${response.code}");
    log("message: ${response.message}");

    String message = "Payment failed";

    switch (response.code) {
      case Razorpay.PAYMENT_CANCELLED:
        message = "Payment cancelled";
        break;

      case Razorpay.NETWORK_ERROR:
        message = "Network error";
        break;

      case Razorpay.INVALID_OPTIONS:
        message = "Invalid payment configuration";
        break;
    }

    _showToast(message);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    paymentLoading.value = false;

    log("💳 EXTERNAL WALLET");
    log("wallet: ${response.walletName}");

    _showToast("External wallet selected: ${response.walletName}");
  }

  void _updateHomeCourse() {
    if (Get.isRegistered<HomeController>()) {
      final home = Get.find<HomeController>();

      log("🏠 HomeController found — hashCode: ${home.hashCode}");

      home.updateCourse(currentCourse.value);
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 3,
      backgroundColor: const Color(0xFF010029),
      textColor: Colors.white,
      fontSize: 14,
      webBgColor: "#010029",
      webShowClose: true,
    );
  }
}
