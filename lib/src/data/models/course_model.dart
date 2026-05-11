class CourseModel {
  final String id;
  final String title;
  final String description;
  final String detailedDescription;
  final String exam;
  final double price;

  final List<String> keypoints;

  final bool isActive;
  final bool isFlagship;
  final bool isEnrolled;

  final String createdBy;

  final String? paymentStatus;
  final DateTime? trialEndsAt;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.detailedDescription,
    required this.exam,
    required this.price,
    required this.keypoints,
    required this.isActive,
    required this.isFlagship,
    required this.isEnrolled,
    required this.createdBy,
    this.paymentStatus,
    this.trialEndsAt,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      detailedDescription: json['detailed_description'] ?? '',
      exam: json['exam'] ?? '',
      price: (json['price'] ?? 0).toDouble(),

      keypoints: List<String>.from(json['keypoints'] ?? []),

      isActive: json['is_active'] ?? false,
      isFlagship: json['is_flagship'] ?? false,
      isEnrolled: json['is_enrolled'] ?? false,

      createdBy: json['created_by'] ?? '',

      paymentStatus: json['payment_status'],

      trialEndsAt: json['trial_ends_at'] != null
          ? DateTime.parse(json['trial_ends_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'detailed_description': detailedDescription,
      'exam': exam,
      'price': price,
      'keypoints': keypoints,
      'is_active': isActive,
      'is_flagship': isFlagship,
      'is_enrolled': isEnrolled,
      'created_by': createdBy,
      'payment_status': paymentStatus,
      'trial_ends_at': trialEndsAt?.toIso8601String(),
    };
  }

  CourseModel copyWith({
    String? id,
    String? title,
    String? description,
    String? detailedDescription,
    String? exam,
    double? price,
    List<String>? keypoints,
    bool? isActive,
    bool? isFlagship,
    bool? isEnrolled,
    String? createdBy,
    String? paymentStatus,
    DateTime? trialEndsAt,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      detailedDescription: detailedDescription ?? this.detailedDescription,
      exam: exam ?? this.exam,
      price: price ?? this.price,
      keypoints: keypoints ?? this.keypoints,
      isActive: isActive ?? this.isActive,
      isFlagship: isFlagship ?? this.isFlagship,
      isEnrolled: isEnrolled ?? this.isEnrolled,
      createdBy: createdBy ?? this.createdBy,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      trialEndsAt: trialEndsAt ?? this.trialEndsAt,
    );
  }
}
