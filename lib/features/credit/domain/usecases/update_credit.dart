import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/credit.dart';
import '../../domain/repositories/credit_repository.dart';

class UpdateCredit {
  final CreditRepository repository;

  UpdateCredit(this.repository);

  Future<Either<Failure, Credit>> call(Credit credit) async {
    return await repository.updateCredit(credit);
  }
}
