import '../../domain/entities/course.dart';

class CourseModel extends Course {
  const CourseModel({
    super.courseId,
    required super.name,
    required super.teacher,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) => CourseModel(
    courseId: json['courseId'] ?? json['id'],
    name: json['name'] as String? ?? '',
    teacher: json['teacher'] as String? ?? '',
  );
  
  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'courseId': courseId,
    'name': name,
    'teacher': teacher,
  };
  
  factory CourseModel.fromEntity(Course course) => CourseModel(
    courseId: course.courseId,
    name: course.name,
    teacher: course.teacher,
  );
}
