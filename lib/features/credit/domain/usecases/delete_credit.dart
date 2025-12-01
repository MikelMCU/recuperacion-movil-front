import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/credit_repository.dart';

class DeleteCredit {
  final CreditRepository repository;

  DeleteCredit(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteCredit(id);
  }
}
