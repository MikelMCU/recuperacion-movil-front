import 'package:equatable/equatable.dart';

class Course extends Equatable {
  final int? courseId;
  final String name;
  final String teacher;

  const Course({
    this.courseId,
    required this.name,
    required this.teacher,
  });

  @override
  List<Object?> get props => [courseId, name, teacher];

  // CopyWith method
  Course copyWith({
    int? courseId,
    String? name,
    String? teacher,
  }) {
    return Course(
      courseId: courseId ?? this.courseId,
      name: name ?? this.name,
      teacher: teacher ?? this.teacher,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'name': name,
      'teacher': teacher,
    };
  }

  // Create from JSON
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      courseId: json['courseId'] ?? json['id'],
      name: json['name'] ?? '',
      teacher: json['teacher'] ?? '',
    );
  }
}
