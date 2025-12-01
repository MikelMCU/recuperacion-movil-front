import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/credit.dart';
import '../../domain/repositories/credit_repository.dart';

class GetCreditsByStudent {
  final CreditRepository repository;

  GetCreditsByStudent(this.repository);

  Future<Either<Failure, List<Credit>>> call(int studentId) async {
    return await repository.getCreditsByStudentId(studentId);
  }
}
