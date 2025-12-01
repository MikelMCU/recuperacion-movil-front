import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import '../../domain/entities/credit.dart';
import '../../domain/usecases/get_all_credits.dart';
import '../../domain/usecases/get_credits_by_student.dart';
import '../../domain/usecases/get_student_average.dart';
import '../../domain/usecases/create_credit.dart';
import '../../domain/usecases/update_credit.dart';
import '../../domain/usecases/delete_credit.dart';

part 'credit_event.dart';
part 'credit_state.dart';

class CreditBloc extends Bloc<CreditEvent, CreditState> {
  final GetAllCredits getAllCredits;
  final GetCreditsByStudent getCreditsByStudent;
  final GetStudentAverage getStudentAverage;
  final CreateCredit createCredit;
  final UpdateCredit updateCredit;
  final DeleteCredit deleteCredit;

  CreditBloc({
    required this.getAllCredits,
    required this.getCreditsByStudent,
    required this.getStudentAverage,
    required this.createCredit,
    required this.updateCredit,
    required this.deleteCredit,
  }) : super(const CreditInitial()) {
    on<GetAllCreditsEvent>(_onGetAllCredits);
    on<GetCreditsByStudentEvent>(_onGetCreditsByStudent);
    on<CreateCreditEvent>(_onCreateCredit);
    on<UpdateCreditEvent>(_onUpdateCredit);
    on<DeleteCreditEvent>(_onDeleteCredit);
  }

  Future<void> _onGetAllCredits(
    GetAllCreditsEvent event,
    Emitter<CreditState> emit,
  ) async {
    emit(const CreditLoading());
    final result = await getAllCredits();
    result.fold(
      (failure) => emit(CreditError(failure.message)),
      (credits) => emit(CreditsLoaded(credits)),
    );
  }

  Future<void> _onGetCreditsByStudent(
    GetCreditsByStudentEvent event,
    Emitter<CreditState> emit,
  ) async {
    emit(const CreditLoading());
    final result = await getCreditsByStudent(event.studentId);
    result.fold(
      (failure) => emit(CreditError(failure.message)),
      (credits) => emit(CreditsLoaded(credits)),
    );
  }

  Future<void> _onCreateCredit(
    CreateCreditEvent event,
    Emitter<CreditState> emit,
  ) async {
    emit(const CreditLoading());
    final result = await createCredit(event.credit);
    result.fold(
      (failure) => emit(CreditError(failure.message)),
      (credit) => emit(CreditCreated(credit)),
    );
  }

  Future<void> _onUpdateCredit(
    UpdateCreditEvent event,
    Emitter<CreditState> emit,
  ) async {
    emit(const CreditLoading());
    final result = await updateCredit(event.credit);
    result.fold(
      (failure) => emit(CreditError(failure.message)),
      (credit) => emit(CreditUpdated(credit)),
    );
  }

  Future<void> _onDeleteCredit(
    DeleteCreditEvent event,
    Emitter<CreditState> emit,
  ) async {
    emit(const CreditLoading());
    final result = await deleteCredit(event.id);
    result.fold(
      (failure) => emit(CreditError(failure.message)),
      (_) => emit(const CreditDeleted()),
    );
  }
}
