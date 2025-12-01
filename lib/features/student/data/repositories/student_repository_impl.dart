import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';
import '../datasources/student_remote_data_source.dart';
import '../models/student_model.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentRemoteDataSource remoteDataSource;

  StudentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Student>>> getAllStudents() async {
    try {
      final remoteStudents = await remoteDataSource.getAllStudents();
      return Right(remoteStudents);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Student>> getStudentById(int id) async {
    try {
      final remoteStudent = await remoteDataSource.getStudentById(id);
      return Right(remoteStudent);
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
  Future<Either<Failure, Student>> createStudent(Student student) async {
    try {
      final studentModel = StudentModel.fromEntity(student);
      final remoteStudent = await remoteDataSource.createStudent(studentModel);
      return Right(remoteStudent);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Student>> updateStudent(Student student) async {
    try {
      final studentModel = StudentModel.fromEntity(student);
      final remoteStudent = await remoteDataSource.updateStudent(studentModel);
      return Right(remoteStudent);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteStudent(int id) async {
    try {
      await remoteDataSource.deleteStudent(id);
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
