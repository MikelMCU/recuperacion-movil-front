import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/credit.dart';
import '../../domain/repositories/credit_repository.dart';

class GetAllCredits {
  final CreditRepository repository;

  GetAllCredits(this.repository);

  Future<Either<Failure, List<Credit>>> call() async {
    return await repository.getAllCredits();
  }
}
