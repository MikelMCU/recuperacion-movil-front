import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import '../../domain/entities/student.dart';
import '../../domain/usecases/get_all_students.dart';
import '../../domain/usecases/create_student.dart';
import '../../domain/usecases/update_student.dart';
import '../../domain/usecases/delete_student.dart';

part 'student_event.dart';
part 'student_state.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  final GetAllStudents getAllStudents;
  final CreateStudent createStudent;
  final UpdateStudent updateStudent;
  final DeleteStudent deleteStudent;

  StudentBloc({
    required this.getAllStudents,
    required this.createStudent,
    required this.updateStudent,
    required this.deleteStudent,
  }) : super(const StudentInitial()) {
    on<GetAllStudentsEvent>(_onGetAllStudents);
    on<CreateStudentEvent>(_onCreateStudent);
    on<UpdateStudentEvent>(_onUpdateStudent);
    on<DeleteStudentEvent>(_onDeleteStudent);
  }

  Future<void> _onGetAllStudents(
    GetAllStudentsEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(const StudentLoading());
    final result = await getAllStudents();
    result.fold(
      (failure) => emit(StudentError(failure.message)),
      (students) => emit(StudentLoaded(students)),
    );
  }

  Future<void> _onCreateStudent(
    CreateStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(const StudentLoading());
    final result = await createStudent(event.student);
    result.fold(
      (failure) => emit(StudentError(failure.message)),
      (student) => emit(StudentCreated(student)),
    );
  }

  Future<void> _onUpdateStudent(
    UpdateStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(const StudentLoading());
    final result = await updateStudent(event.student);
    result.fold(
      (failure) => emit(StudentError(failure.message)),
      (student) => emit(StudentUpdated(student)),
    );
  }

  Future<void> _onDeleteStudent(
    DeleteStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(const StudentLoading());
    final result = await deleteStudent(event.id);
    result.fold(
      (failure) => emit(StudentError(failure.message)),
      (_) => emit(const StudentDeleted()),
    );
  }
}
