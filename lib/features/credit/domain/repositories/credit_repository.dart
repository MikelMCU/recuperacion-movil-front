import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/credit.dart';

abstract class CreditRepository {
  Future<Either<Failure, List<Credit>>> getAllCredits();
  Future<Either<Failure, List<Credit>>> getCreditsByStudentId(int studentId);
  Future<Either<Failure, double>> getStudentAverage(int studentId);
  Future<Either<Failure, Credit>> getCreditById(int id);
  Future<Either<Failure, Credit>> createCredit(Credit credit);
  Future<Either<Failure, Credit>> updateCredit(Credit credit);
  Future<Either<Failure, void>> deleteCredit(int id);
}
