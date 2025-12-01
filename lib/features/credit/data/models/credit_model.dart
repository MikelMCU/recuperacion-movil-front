import '../../domain/entities/credit.dart';

class CreditModel extends Credit {
  const CreditModel({
    super.creditId,
    required super.studentId,
    required super.courseId,
    required super.grade,
    required super.attempt,
  });

  factory CreditModel.fromJson(Map<String, dynamic> json) => CreditModel(
    creditId: json['creditId'] ?? json['id'],
    studentId: json['studentId'] as int? ?? 0,
    courseId: json['courseId'] as int? ?? 0,
    grade: (json['grade'] as num?)?.toDouble() ?? 0.0,
    attempt: json['attempt'] as int? ?? 1,
  );
  
  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'creditId': creditId,
    'studentId': studentId,
    'courseId': courseId,
    'grade': grade,
    'attempt': attempt,
  };
  
  factory CreditModel.fromEntity(Credit credit) => CreditModel(
    creditId: credit.creditId,
    studentId: credit.studentId,
    courseId: credit.courseId,
    grade: credit.grade,
    attempt: credit.attempt,
  );
}
