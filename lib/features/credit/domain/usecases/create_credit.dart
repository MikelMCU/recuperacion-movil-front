import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/credit.dart';
import '../../domain/repositories/credit_repository.dart';

class CreateCredit {
  final CreditRepository repository;

  CreateCredit(this.repository);

  Future<Either<Failure, Credit>> call(Credit credit) async {
    return await repository.createCredit(credit);
  }
}
