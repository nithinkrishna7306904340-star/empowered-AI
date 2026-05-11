import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:empowered_ai/src/core/network/dio_client.dart';
import 'package:empowered_ai/src/core/network/failure.dart';
import 'package:empowered_ai/src/core/url.dart';
import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:empowered_ai/src/domain/repositories/courses/course_repo.dart';

class CourseRepoImpl implements CourseRepo {
  @override
  Future<Either<Failure, Map<String, dynamic>>> fetchCourses() async {
    final url = "${Url.baseUrl}/${Url.getNewcourses}";

    try {
      final response = await DioClient.dio.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;

        final List<CourseModel> courseList = data
            .map((e) => CourseModel.fromJson(e))
            .toList();

        return right({"courses": courseList});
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
