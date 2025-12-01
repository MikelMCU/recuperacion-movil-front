import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';

class GetAllStudents {
  final StudentRepository repository;

  GetAllStudents(this.repository);

  Future<Either<Failure, List<Student>>> call() async {
    return await repository.getAllStudents();
  }
}
