// class UserModel {
//   final String id;
//   final String name;
//   final String email;
//   final int rank;
//   final double averageScore;
//   final int testsTaken;

//   UserModel({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.rank,
//     required this.averageScore,
//     required this.testsTaken,
//   });

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['user_id'],
//       name: json['name'],
//       email: json['email'],
//       rank: json['rank'] ?? 0,
//       averageScore: (json['average_score'] ?? 0).toDouble(),
//       testsTaken: json['tests_taken'] ?? 0,
//     );
//   }
// }

class UserModel {
  final String userId;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? dateOfBirth;
  final String? gender;
  final String? targetExam;
  final String? level;
  final List<String>? preferredSubjects;
  final String? studyGoal;
  final int rank;
  final double averageScore;
  final int testsTaken;

  UserModel({
    required this.userId,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.dateOfBirth,
    this.gender,
    this.targetExam,
    this.level,
    this.preferredSubjects,
    this.studyGoal,
    required this.rank,
    required this.averageScore,
    required this.testsTaken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      dateOfBirth: json['date_of_birth'],
      gender: json['gender'],
      targetExam: json['target_exam'],
      level: json['level'],
      preferredSubjects: json['preferred_subjects'] != null
          ? List<String>.from(json['preferred_subjects'])
          : null,
      studyGoal: json['study_goal'],
      rank: json['rank'] ?? 0,
      averageScore: (json['average_score'] ?? 0).toDouble(),
      testsTaken: json['tests_taken'] ?? 0,
    );
  }
}
