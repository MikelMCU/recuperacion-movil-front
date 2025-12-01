import 'package:equatable/equatable.dart';

class Credit extends Equatable {
  final int? creditId;
  final int studentId;
  final int courseId;
  final double grade;
  final int attempt;

  const Credit({
    this.creditId,
    required this.studentId,
    required this.courseId,
    required this.grade,
    required this.attempt,
  });

  @override
  List<Object?> get props => [creditId, studentId, courseId, grade, attempt];

  // CopyWith method
  Credit copyWith({
    int? creditId,
    int? studentId,
    int? courseId,
    double? grade,
    int? attempt,
  }) {
    return Credit(
      creditId: creditId ?? this.creditId,
      studentId: studentId ?? this.studentId,
      courseId: courseId ?? this.courseId,
      grade: grade ?? this.grade,
      attempt: attempt ?? this.attempt,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'creditId': creditId,
      'studentId': studentId,
      'courseId': courseId,
      'grade': grade,
      'attempt': attempt,
    };
  }

  // Create from JSON
  factory Credit.fromJson(Map<String, dynamic> json) {
    return Credit(
      creditId: json['creditId'] ?? json['id'],
      studentId: json['studentId'] ?? 0,
      courseId: json['courseId'] ?? 0,
      grade: (json['grade'] ?? 0.0).toDouble(),
      attempt: json['attempt'] ?? 1,
    );
  }
}
