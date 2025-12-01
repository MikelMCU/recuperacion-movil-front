import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/credit.dart';
import '../../domain/repositories/credit_repository.dart';
import '../datasources/credit_remote_data_source.dart';
import '../models/credit_model.dart';

class CreditRepositoryImpl implements CreditRepository {
  final CreditRemoteDataSource remoteDataSource;

  CreditRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Credit>>> getAllCredits() async {
    try {
      final remoteCredits = await remoteDataSource.getAllCredits();
      return Right(remoteCredits);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Credit>>> getCreditsByStudentId(
      int studentId) async {
    try {
      final remoteCredits =
          await remoteDataSource.getCreditsByStudentId(studentId);
      return Right(remoteCredits);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, double>> getStudentAverage(int studentId) async {
    try {
      final average = await remoteDataSource.getStudentAverage(studentId);
      return Right(average);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Credit>> getCreditById(int id) async {
    try {
      final remoteCredit = await remoteDataSource.getCreditById(id);
      return Right(remoteCredit);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Credit>> createCredit(Credit credit) async {
    try {
      final creditModel = CreditModel.fromEntity(credit);
      final remoteCredit = await remoteDataSource.createCredit(creditModel);
      return Right(remoteCredit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Credit>> updateCredit(Credit credit) async {
    try {
      final creditModel = CreditModel.fromEntity(credit);
      final remoteCredit = await remoteDataSource.updateCredit(creditModel);
      return Right(remoteCredit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCredit(int id) async {
    try {
      await remoteDataSource.deleteCredit(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }
}
