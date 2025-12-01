part of 'credit_bloc.dart';

abstract class CreditState {
  const CreditState();
}

class CreditInitial extends CreditState {
  const CreditInitial();
}

class CreditLoading extends CreditState {
  const CreditLoading();
}

class CreditsLoaded extends CreditState {
  final List<Credit> credits;

  const CreditsLoaded(this.credits);
}

class CreditDetailLoaded extends CreditState {
  final Credit credit;

  const CreditDetailLoaded(this.credit);
}

class StudentAverageLoaded extends CreditState {
  final double average;

  const StudentAverageLoaded(this.average);
}

class CreditCreated extends CreditState {
  final Credit credit;

  const CreditCreated(this.credit);
}

class CreditUpdated extends CreditState {
  final Credit credit;

  const CreditUpdated(this.credit);
}

class CreditDeleted extends CreditState {
  const CreditDeleted();
}

class CreditError extends CreditState {
  final String message;

  const CreditError(this.message);
}
