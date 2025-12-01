import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/course.dart';

abstract class CourseRepository {
  Future<Either<Failure, List<Course>>> getAllCourses();
  Future<Either<Failure, Course>> getCourseById(int id);
  Future<Either<Failure, Course>> createCourse(Course course);
  Future<Either<Failure, Course>> updateCourse(Course course);
  Future<Either<Failure, void>> deleteCourse(int id);
}
