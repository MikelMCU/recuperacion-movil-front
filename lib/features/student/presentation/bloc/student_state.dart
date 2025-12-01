part of 'student_bloc.dart';

abstract class StudentState {
  const StudentState();
}

class StudentInitial extends StudentState {
  const StudentInitial();
}

class StudentLoading extends StudentState {
  const StudentLoading();
}

class StudentLoaded extends StudentState {
  final List<Student> students;

  const StudentLoaded(this.students);
}

class StudentDetailLoaded extends StudentState {
  final Student student;

  const StudentDetailLoaded(this.student);
}

class StudentCreated extends StudentState {
  final Student student;

  const StudentCreated(this.student);
}

class StudentUpdated extends StudentState {
  final Student student;

  const StudentUpdated(this.student);
}

class StudentDeleted extends StudentState {
  const StudentDeleted();
}

class StudentError extends StudentState {
  final String message;

  const StudentError(this.message);
}
