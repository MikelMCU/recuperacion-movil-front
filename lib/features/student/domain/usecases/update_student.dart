import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';

class UpdateStudent {
  final StudentRepository repository;

  UpdateStudent(this.repository);

  Future<Either<Failure, Student>> call(Student student) async {
    return await repository.updateStudent(student);
  }
}
