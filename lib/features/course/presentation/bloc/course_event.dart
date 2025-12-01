part of 'course_bloc.dart';

abstract class CourseEvent {
  const CourseEvent();
}

class GetAllCoursesEvent extends CourseEvent {
  const GetAllCoursesEvent();
}

class GetCourseByIdEvent extends CourseEvent {
  final int id;

  const GetCourseByIdEvent(this.id);
}

class CreateCourseEvent extends CourseEvent {
  final Course course;

  const CreateCourseEvent(this.course);
}

class UpdateCourseEvent extends CourseEvent {
  final Course course;

  const UpdateCourseEvent(this.course);
}

class DeleteCourseEvent extends CourseEvent {
  final int id;

  const DeleteCourseEvent(this.id);
}
