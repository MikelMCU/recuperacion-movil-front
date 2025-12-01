import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/student_repository.dart';

class DeleteStudent {
  final StudentRepository repository;

  DeleteStudent(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteStudent(id);
  }
}
