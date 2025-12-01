part of 'credit_bloc.dart';

abstract class CreditEvent {
  const CreditEvent();
}

class GetAllCreditsEvent extends CreditEvent {
  const GetAllCreditsEvent();
}

class GetCreditsByStudentEvent extends CreditEvent {
  final int studentId;

  const GetCreditsByStudentEvent(this.studentId);
}

class GetStudentAverageEvent extends CreditEvent {
  final int studentId;

  const GetStudentAverageEvent(this.studentId);
}

class GetCreditByIdEvent extends CreditEvent {
  final int id;

  const GetCreditByIdEvent(this.id);
}

class CreateCreditEvent extends CreditEvent {
  final Credit credit;

  const CreateCreditEvent(this.credit);
}

class UpdateCreditEvent extends CreditEvent {
  final Credit credit;

  const UpdateCreditEvent(this.credit);
}

class DeleteCreditEvent extends CreditEvent {
  final int id;

  const DeleteCreditEvent(this.id);
}
