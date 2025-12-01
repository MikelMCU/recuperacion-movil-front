import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/credit_repository.dart';

class GetStudentAverage {
  final CreditRepository repository;

  GetStudentAverage(this.repository);

  Future<Either<Failure, double>> call(int studentId) async {
    return await repository.getStudentAverage(studentId);
  }
}
