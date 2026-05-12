import 'package:dartz/dartz.dart';
import 'package:empowered_ai/src/core/network/failure.dart';

abstract class PaymentRepo {
  Future<Either<Failure, Map<String, dynamic>>> createPaymentOrder({
    required String courseId,
    required bool directPurchase,
  });
}
