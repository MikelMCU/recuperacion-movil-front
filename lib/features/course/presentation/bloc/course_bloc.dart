import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import '../../domain/entities/course.dart';
import '../../domain/usecases/get_all_courses.dart';
import '../../domain/usecases/create_course.dart';
import '../../domain/usecases/update_course.dart';
import '../../domain/usecases/delete_course.dart';

part 'course_event.dart';
part 'course_state.dart';

class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final GetAllCourses getAllCourses;
  final CreateCourse createCourse;
  final UpdateCourse updateCourse;
  final DeleteCourse deleteCourse;

  CourseBloc({
    required this.getAllCourses,
    required this.createCourse,
    required this.updateCourse,
    required this.deleteCourse,
  }) : super(const CourseInitial()) {
    on<GetAllCoursesEvent>(_onGetAllCourses);
    on<CreateCourseEvent>(_onCreateCourse);
    on<UpdateCourseEvent>(_onUpdateCourse);
    on<DeleteCourseEvent>(_onDeleteCourse);
  }

  Future<void> _onGetAllCourses(
    GetAllCoursesEvent event,
    Emitter<CourseState> emit,
  ) async {
    emit(const CourseLoading());
    final result = await getAllCourses();
    result.fold(
      (failure) => emit(CourseError(failure.message)),
      (courses) => emit(CourseLoaded(courses)),
    );
  }

  Future<void> _onCreateCourse(
    CreateCourseEvent event,
    Emitter<CourseState> emit,
  ) async {
    emit(const CourseLoading());
    final result = await createCourse(event.course);
    result.fold(
      (failure) => emit(CourseError(failure.message)),
      (course) => emit(CourseCreated(course)),
    );
  }

  Future<void> _onUpdateCourse(
    UpdateCourseEvent event,
    Emitter<CourseState> emit,
  ) async {
    emit(const CourseLoading());
    final result = await updateCourse(event.course);
    result.fold(
      (failure) => emit(CourseError(failure.message)),
      (course) => emit(CourseUpdated(course)),
    );
  }

  Future<void> _onDeleteCourse(
    DeleteCourseEvent event,
    Emitter<CourseState> emit,
  ) async {
    emit(const CourseLoading());
    final result = await deleteCourse(event.id);
    result.fold(
      (failure) => emit(CourseError(failure.message)),
      (_) => emit(const CourseDeleted()),
    );
  }
}
