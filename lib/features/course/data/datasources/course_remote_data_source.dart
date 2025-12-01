import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/course_model.dart';

abstract class CourseRemoteDataSource {
  Future<List<CourseModel>> getAllCourses();
  Future<CourseModel> getCourseById(int id);
  Future<CourseModel> createCourse(CourseModel course);
  Future<CourseModel> updateCourse(CourseModel course);
  Future<void> deleteCourse(int id);
}

class CourseRemoteDataSourceImpl implements CourseRemoteDataSource {
  final Dio dio;

  CourseRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CourseModel>> getAllCourses() async {
    try {
      final response = await dio
          .get(
            ApiConstants.coursesEndpoint,
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data is List
            ? response.data
            : response.data['data'] ?? [];
        return (data).map((json) => CourseModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al obtener cursos');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CourseModel> getCourseById(int id) async {
    try {
      final response = await dio
          .get(
            '${ApiConstants.coursesEndpoint}/$id',
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 200) {
        final data =
            response.data is Map ? response.data : response.data['data'];
        return CourseModel.fromJson(data);
      } else {
        throw NotFoundException('Curso no encontrado');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CourseModel> createCourse(CourseModel course) async {
    try {
      final response = await dio
          .post(
            ApiConstants.coursesEndpoint,
            data: course.toJson(),
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data =
            response.data is Map ? response.data : response.data['data'];
        return CourseModel.fromJson(data);
      } else {
        throw ServerException('Error al crear curso');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CourseModel> updateCourse(CourseModel course) async {
    try {
      final response = await dio
          .put(
            '${ApiConstants.coursesEndpoint}/${course.courseId}',
            data: course.toJson(),
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 200) {
        final data =
            response.data is Map ? response.data : response.data['data'];
        return CourseModel.fromJson(data);
      } else {
        throw ServerException('Error al actualizar curso');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> deleteCourse(int id) async {
    try {
      final response = await dio
          .delete(
            '${ApiConstants.coursesEndpoint}/$id',
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException('Error al eliminar curso');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  AppException _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('Timeout de conexión');
      case DioExceptionType.connectionError:
        return NetworkException('Error de conexión');
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 401) {
          return UnauthorizedException('No autorizado');
        } else if (e.response?.statusCode == 404) {
          return NotFoundException('Recurso no encontrado');
        } else {
          return ServerException(
              'Error del servidor: ${e.response?.statusCode}');
        }
      default:
        return UnknownException('Error desconocido: ${e.message}');
    }
  }
}
