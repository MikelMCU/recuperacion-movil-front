part of 'student_bloc.dart';

abstract class StudentEvent {
  const StudentEvent();
}

class GetAllStudentsEvent extends StudentEvent {
  const GetAllStudentsEvent();
}

class GetStudentByIdEvent extends StudentEvent {
  final int id;

  const GetStudentByIdEvent(this.id);
}

class CreateStudentEvent extends StudentEvent {
  final Student student;

  const CreateStudentEvent(this.student);
}

class UpdateStudentEvent extends StudentEvent {
  final Student student;

  const UpdateStudentEvent(this.student);
}

class DeleteStudentEvent extends StudentEvent {
  final int id;

  const DeleteStudentEvent(this.id);
}
