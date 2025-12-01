import 'package:equatable/equatable.dart';

class Student extends Equatable {
  final int? studentId;
  final String name;
  final String email;

  const Student({
    this.studentId,
    required this.name,
    required this.email,
  });

  @override
  List<Object?> get props => [studentId, name, email];

  // CopyWith method
  Student copyWith({
    int? studentId,
    String? name,
    String? email,
  }) {
    return Student(
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      email: email ?? this.email,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'name': name,
      'email': email,
    };
  }

  // Create from JSON
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      studentId: json['studentId'] ?? json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}