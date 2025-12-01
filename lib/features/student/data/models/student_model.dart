import '../../domain/entities/student.dart';

class StudentModel extends Student {
  const StudentModel({
    super.studentId,
    required super.name,
    required super.email,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) => StudentModel(
    studentId: json['studentId'] ?? json['id'],
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
  );
  
  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'studentId': studentId,
    'name': name,
    'email': email,
  };
  
  factory StudentModel.fromEntity(Student student) => StudentModel(
    studentId: student.studentId,
    name: student.name,
    email: student.email,
  );
}