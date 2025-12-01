import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

// Student feature
import 'features/student/data/datasources/student_remote_data_source.dart';
import 'features/student/data/repositories/student_repository_impl.dart';
import 'features/student/domain/repositories/student_repository.dart';
import 'features/student/domain/usecases/create_student.dart';
import 'features/student/domain/usecases/delete_student.dart';
import 'features/student/domain/usecases/get_all_students.dart';
import 'features/student/domain/usecases/update_student.dart';
import 'features/student/presentation/bloc/student_bloc.dart';

// Course feature
import 'features/course/data/datasources/course_remote_data_source.dart';
import 'features/course/data/repositories/course_repository_impl.dart';
import 'features/course/domain/repositories/course_repository.dart';
import 'features/course/domain/usecases/create_course.dart';
import 'features/course/domain/usecases/delete_course.dart';
import 'features/course/domain/usecases/get_all_courses.dart';
import 'features/course/domain/usecases/update_course.dart';
import 'features/course/presentation/bloc/course_bloc.dart';

// Credit feature
import 'features/credit/data/datasources/credit_remote_data_source.dart';
import 'features/credit/data/repositories/credit_repository_impl.dart';
import 'features/credit/domain/repositories/credit_repository.dart';
import 'features/credit/domain/usecases/create_credit.dart';
import 'features/credit/domain/usecases/delete_credit.dart';
import 'features/credit/domain/usecases/get_credits_by_student.dart';
import 'features/credit/domain/usecases/get_student_average.dart';
import 'features/credit/domain/usecases/update_credit.dart';
import 'features/credit/domain/usecases/get_all_credits.dart';
import 'features/credit/presentation/bloc/credit_bloc.dart';

final getIt = GetIt.instance;
final sl = getIt; // Alias para compatibilidad

void setupInjection() {
  // ==================== EXTERNAL ====================
  getIt.registerSingleton<http.Client>(
    http.Client(),
  );

  getIt.registerSingleton<Dio>(
    Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    ),
  );

  // ==================== STUDENT FEATURE ====================
  
  // Remote Data Source
  getIt.registerSingleton<StudentRemoteDataSource>(
    StudentRemoteDataSourceImpl(client: getIt<http.Client>()),
  );

  // Repository
  getIt.registerSingleton<StudentRepository>(
    StudentRepositoryImpl(remoteDataSource: getIt<StudentRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerSingleton<GetAllStudents>(
    GetAllStudents(getIt<StudentRepository>()),
  );

  getIt.registerSingleton<CreateStudent>(
    CreateStudent(getIt<StudentRepository>()),
  );

  getIt.registerSingleton<UpdateStudent>(
    UpdateStudent(getIt<StudentRepository>()),
  );

  getIt.registerSingleton<DeleteStudent>(
    DeleteStudent(getIt<StudentRepository>()),
  );

  // BLoC
  getIt.registerFactory<StudentBloc>(
    () => StudentBloc(
      getAllStudents: getIt<GetAllStudents>(),
      createStudent: getIt<CreateStudent>(),
      updateStudent: getIt<UpdateStudent>(),
      deleteStudent: getIt<DeleteStudent>(),
    ),
  );

  // ==================== COURSE FEATURE ====================
  
  // Remote Data Source
  getIt.registerSingleton<CourseRemoteDataSource>(
    CourseRemoteDataSourceImpl(dio: getIt<Dio>()),
  );

  // Repository
  getIt.registerSingleton<CourseRepository>(
    CourseRepositoryImpl(remoteDataSource: getIt<CourseRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerSingleton<GetAllCourses>(
    GetAllCourses(getIt<CourseRepository>()),
  );

  getIt.registerSingleton<CreateCourse>(
    CreateCourse(getIt<CourseRepository>()),
  );

  getIt.registerSingleton<UpdateCourse>(
    UpdateCourse(getIt<CourseRepository>()),
  );

  getIt.registerSingleton<DeleteCourse>(
    DeleteCourse(getIt<CourseRepository>()),
  );

  // BLoC
  getIt.registerFactory<CourseBloc>(
    () => CourseBloc(
      getAllCourses: getIt<GetAllCourses>(),
      createCourse: getIt<CreateCourse>(),
      updateCourse: getIt<UpdateCourse>(),
      deleteCourse: getIt<DeleteCourse>(),
    ),
  );

  // ==================== CREDIT FEATURE ====================
  
  // Remote Data Source
  getIt.registerSingleton<CreditRemoteDataSource>(
    CreditRemoteDataSourceImpl(dio: getIt<Dio>()),
  );

  // Repository
  getIt.registerSingleton<CreditRepository>(
    CreditRepositoryImpl(remoteDataSource: getIt<CreditRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerSingleton<GetAllCredits>(
    GetAllCredits(getIt<CreditRepository>()),
  );

  getIt.registerSingleton<GetCreditsByStudent>(
    GetCreditsByStudent(getIt<CreditRepository>()),
  );

  getIt.registerSingleton<GetStudentAverage>(
    GetStudentAverage(getIt<CreditRepository>()),
  );

  getIt.registerSingleton<CreateCredit>(
    CreateCredit(getIt<CreditRepository>()),
  );

  getIt.registerSingleton<UpdateCredit>(
    UpdateCredit(getIt<CreditRepository>()),
  );

  getIt.registerSingleton<DeleteCredit>(
    DeleteCredit(getIt<CreditRepository>()),
  );

  // BLoC
  getIt.registerFactory<CreditBloc>(
    () => CreditBloc(
      getAllCredits: getIt<GetAllCredits>(),
      getCreditsByStudent: getIt<GetCreditsByStudent>(),
      getStudentAverage: getIt<GetStudentAverage>(),
      createCredit: getIt<CreateCredit>(),
      updateCredit: getIt<UpdateCredit>(),
      deleteCredit: getIt<DeleteCredit>(),
    ),
  );
}