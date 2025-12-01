import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';

class CreateCourse {
  final CourseRepository repository;

  CreateCourse(this.repository);

  Future<Either<Failure, Course>> call(Course course) async {
    return await repository.createCourse(course);
  }
}
