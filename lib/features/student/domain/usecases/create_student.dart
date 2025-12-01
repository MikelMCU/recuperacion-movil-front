import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';

class CreateStudent {
  final StudentRepository repository;

  CreateStudent(this.repository);

  Future<Either<Failure, Student>> call(Student student) async {
    return await repository.createStudent(student);
  }
}
