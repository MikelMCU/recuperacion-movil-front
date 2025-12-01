part of 'course_bloc.dart';

abstract class CourseState {
  const CourseState();
}

class CourseInitial extends CourseState {
  const CourseInitial();
}

class CourseLoading extends CourseState {
  const CourseLoading();
}

class CourseLoaded extends CourseState {
  final List<Course> courses;

  const CourseLoaded(this.courses);
}

class CourseDetailLoaded extends CourseState {
  final Course course;

  const CourseDetailLoaded(this.course);
}

class CourseCreated extends CourseState {
  final Course course;

  const CourseCreated(this.course);
}

class CourseUpdated extends CourseState {
  final Course course;

  const CourseUpdated(this.course);
}

class CourseDeleted extends CourseState {
  const CourseDeleted();
}

class CourseError extends CourseState {
  final String message;

  const CourseError(this.message);
}
