import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:empowered_ai/src/core/network/dio_client.dart';
import 'package:empowered_ai/src/core/network/failure.dart';
import 'package:empowered_ai/src/core/url.dart';
import 'package:empowered_ai/src/domain/repositories/paymentsRepo/payment_repo.dart';

class PaymentRepoImpl implements PaymentRepo {
  @override
  Future<Either<Failure, Map<String, dynamic>>> createPaymentOrder({
    required String courseId,
    required bool directPurchase,
  }) async {
    try {
      final url = "${Url.baseUrl}/${Url.requestPayment}";

      final data = jsonEncode({
        "course_id": courseId,
        "direct_purchase": directPurchase,
      });
      final response = await DioClient.dio.post(url, data: data);

      if (response.statusCode == 200) {
        return right({
          "orderId": response.data['order_id'],
          "amount": response.data['amount'],
          "currency": response.data['currency'],
          "key": response.data['razorpay_key_id'],
        });
      } else {
        return Left(Failure(message: "${response.statusMessage}"));
      }
    } on DioException catch (e) {
      log("❌ Dio error: ${e.message}");

      return left(
        Failure(
          message:
              e.response?.data?['detail']?.toString() ??
              "Something went wrong!",
        ),
      );
    } catch (e) {
      log("💥 Unexpected error: $e");

      return left(Failure(message: "$e"));
    }
  }
}
