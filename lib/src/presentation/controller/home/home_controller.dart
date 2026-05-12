import 'dart:developer';

import 'package:empowered_ai/src/data/models/course_model.dart';
import 'package:empowered_ai/src/data/models/enrolled_course.dart';
import 'package:empowered_ai/src/data/models/exam_model.dart';
import 'package:empowered_ai/src/data/models/user_model.dart';
import 'package:empowered_ai/src/data/repositories/courses/course_repo_impl.dart';
import 'package:empowered_ai/src/data/repositories/dashboard/dashboard_repoImpl.dart';
import 'package:empowered_ai/src/data/repositories/exam/exam_repoImpl.dart';
import 'package:empowered_ai/src/data/repositories/profile/profile_repo_impl.dart';
import 'package:empowered_ai/src/domain/repositories/courses/course_repo.dart';
import 'package:empowered_ai/src/domain/repositories/dashboard/dashboard_repo.dart';
import 'package:empowered_ai/src/domain/repositories/exam/exam_repo.dart';
import 'package:empowered_ai/src/domain/repositories/profile/profile_repo.dart';
import 'package:empowered_ai/src/presentation/controller/exam/exam_controller.dart';
import 'package:empowered_ai/src/presentation/screens/exam/exam_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  // ───────────────── COURSE DATA ─────────────────

  RxList<CourseModel> courseList = <CourseModel>[].obs;

  RxList<EnrolledCourse> enrolledCourses = <EnrolledCourse>[].obs;

  Rxn<EnrolledCourse> selectedCourse = Rxn<EnrolledCourse>();

  // ───────────────── UI STATES ─────────────────

  RxInt currentIndex = 0.obs;

  RxBool isSidebarVisible = true.obs;

  RxBool isMenuOpen = true.obs;

  RxBool isLoading = false.obs;

  // ───────────────── COURSE LOADING ─────────────────

  RxBool courseLoading = true.obs;

  RxBool errorinCoursefetch = false.obs;

  // ───────────────── DASHBOARD ─────────────────

  RxBool dashboardLoading = true.obs;

  RxBool errorindashBoardfetch = false.obs;

  RxList<int> recentScores = <int>[].obs;

  RxList<String> dashboardweakAreas = <String>[].obs;

  RxList<Map<String, dynamic>> topicDetails = <Map<String, dynamic>>[].obs;

  // ───────────────── USER ─────────────────

  Rxn<UserModel> user = Rxn<UserModel>();

  RxnInt totalQuestions = RxnInt();

  RxnInt correctAnswers = RxnInt();

  RxnDouble accuracy = RxnDouble();

  RxnInt rank = RxnInt();

  RxnDouble percentile = RxnDouble();

  RxnInt latestScore = RxnInt();

  RxList<String> mentorAdvice = <String>[].obs;

  // ───────────────── REPOSITORIES ─────────────────

  final CourseRepo _courseRepo = CourseRepoImpl();

  final ExamRepo _examRepo = ExamRepoimpl();

  final ProfileRepo _profileRepo = ProfileRepoImpl();

  final DashboardRepo _dashboardRepo = DashboardRepoimpl();

  // ───────────────── LIFECYCLE ─────────────────

  @override
  void onInit() {
    super.onInit();

    profile();

    fetchCourses();
  }

  // ───────────────── UI HELPERS ─────────────────

  void toggleMenu() => isMenuOpen.toggle();

  void toggleSidebar() => isSidebarVisible.toggle();

  // ───────────────── FILTERS ─────────────────

  RxString selectedFilter = 'All Courses'.obs;

  List<String> get filters {
    final exams = courseList
        .map((e) => e.title.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();

    exams.sort();

    return ['All Courses', ...exams];
  }

  List<CourseModel> get filteredCourses {
    if (selectedFilter.value == 'All Courses') {
      return courseList;
    }

    return courseList
        .where(
          (course) =>
              course.title.toLowerCase() == selectedFilter.value.toLowerCase(),
        )
        .toList();
  }

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  // ───────────────── COURSE HELPERS ─────────────────

  CourseModel? getCourseById(String id) {
    try {
      return courseList.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  void updateCourse(CourseModel updated) {
    final index = courseList.indexWhere((course) => course.id == updated.id);

    if (index != -1) {
      courseList[index] = updated;

      // important for reactive rebuilds
      courseList.refresh();

      log("✅ Course updated: ${updated.title}");
    }
  }

  // ───────────────── DASHBOARD COURSE CHANGE ─────────────────

  void changeCourse(EnrolledCourse course) {
    selectedCourse.value = course;

    fetchdashBoard(courseId: course.courseId);
  }

  // ───────────────── DASHBOARD FETCH ─────────────────

  void fetchdashBoard({required String courseId}) async {
    try {
      dashboardLoading.value = true;

      errorindashBoardfetch.value = false;

      final res = await _dashboardRepo.fetchDashboardDetails(
        courseId: courseId,
      );

      res.fold(
        (l) {
          errorindashBoardfetch.value = true;
        },
        (R) {
          recentScores.assignAll(
            ((R['recent_scores'] as List?) ?? [])
                .map((e) => (e is num) ? e.round() : 0)
                .toList(),
          );

          dashboardweakAreas.assignAll(
            List<String>.from(R['weak_areas'] ?? []),
          );

          // Repo returns the data under 'topic_details' (snake_case match
          // with backend); the previous 'topics' key never resolved, so
          // topicDetails was silently empty for every dashboard fetch.
          topicDetails.assignAll(
            List<Map<String, dynamic>>.from(R['topic_details'] ?? []),
          );

          latestScore.value = R['latest_score'];

          totalQuestions.value = R['total_questions'];

          correctAnswers.value = R['correct_answers'];

          accuracy.value = (R['accuracy'] as num?)?.toDouble();

          rank.value = R['rank'];

          percentile.value = (R['percentile'] as num?)?.toDouble();

          mentorAdvice.assignAll(List<String>.from(R['mentor_advice'] ?? []));
        },
      );
    } catch (e) {
      errorindashBoardfetch.value = true;

      log("Dashboard error: $e");
    } finally {
      dashboardLoading.value = false;
    }
  }

  // ───────────────── PROFILE ─────────────────

  void profile() async {
    try {
      isLoading.value = true;

      final res = await _profileRepo.getMyprofile();

      res.fold(
        (l) {
          log("❌ Failed to fetch enrolled courses");
        },
        (R) {
          user.value = UserModel.fromJson(R['user']);

          final List<EnrolledCourse> courses = R['course'] ?? [];

          enrolledCourses.assignAll(courses);

          if (courses.isNotEmpty && selectedCourse.value == null) {
            selectedCourse.value = courses.first;

            fetchdashBoard(courseId: courses.first.courseId);
          }
        },
      );
    } catch (e) {
      log("💥 Error in getMyprofile(): $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ───────────────── FETCH COURSES ─────────────────

  void fetchCourses() async {
    try {
      courseLoading.value = true;

      errorinCoursefetch.value = false;

      final res = await _courseRepo.fetchCourses();

      res.fold(
        (l) {
          errorinCoursefetch.value = true;

          log("❌ Failed to fetch courses");
        },
        (R) {
          courseList.assignAll(R['courses']);

          log("✅ Fetched ${courseList.length} courses");

          for (final course in courseList) {
            log("COURSE ID => ${course.id}");
          }
        },
      );
    } catch (e) {
      errorinCoursefetch.value = true;

      log("💥 Error in fetchCourses(): $e");
    } finally {
      courseLoading.value = false;
    }
  }

  // ───────────────── START EXAM ─────────────────

  void getqstns({required String courseId}) async {
    try {
      EasyLoading.show();

      final res = await _examRepo.getQstns(courseId: courseId);

      res.fold(
        (l) {
          Fluttertoast.showToast(
            msg: l.message,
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
        },
        (R) {
          final List<QuestionModel> qns = R["qns"];

          final String testId = R["test_id"];

          Get.to(
            () => ExamPageview(),
            binding: BindingsBuilder(() {
              Get.put(
                ExamController(
                  questions: qns,
                  testId: testId,
                  exm: selectedCourse.value?.title ?? "",
                ),
              );
            }),
          );
        },
      );
    } catch (e) {
      log("⚠️ Error in getqstns(): $e");
    } finally {
      EasyLoading.dismiss();
    }
  }
}
