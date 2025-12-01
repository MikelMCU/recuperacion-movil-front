import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/credit_model.dart';

abstract class CreditRemoteDataSource {
  Future<List<CreditModel>> getAllCredits();
  Future<List<CreditModel>> getCreditsByStudentId(int studentId);
  Future<double> getStudentAverage(int studentId);
  Future<CreditModel> getCreditById(int id);
  Future<CreditModel> createCredit(CreditModel credit);
  Future<CreditModel> updateCredit(CreditModel credit);
  Future<void> deleteCredit(int id);
}

class CreditRemoteDataSourceImpl implements CreditRemoteDataSource {
  final Dio dio;

  CreditRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CreditModel>> getAllCredits() async {
    try {
      final response = await dio
          .get(
            ApiConstants.creditsEndpoint,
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
        return (data).map((json) => CreditModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al obtener créditos');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<List<CreditModel>> getCreditsByStudentId(int studentId) async {
    try {
      final response = await dio
          .get(
            '${ApiConstants.creditsEndpoint}/student/$studentId',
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
        return (data).map((json) => CreditModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al obtener créditos del estudiante');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<double> getStudentAverage(int studentId) async {
    try {
      final response = await dio
          .get(
            '${ApiConstants.creditsEndpoint}/student/$studentId/average',
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 200) {
        final average = response.data is Map
            ? response.data['average'] ?? 0.0
            : response.data ?? 0.0;
        return (average as num).toDouble();
      } else {
        throw ServerException('Error al obtener promedio del estudiante');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CreditModel> getCreditById(int id) async {
    try {
      final response = await dio
          .get(
            '${ApiConstants.creditsEndpoint}/$id',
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
        return CreditModel.fromJson(data);
      } else {
        throw NotFoundException('Crédito no encontrado');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CreditModel> createCredit(CreditModel credit) async {
    try {
      final response = await dio
          .post(
            ApiConstants.creditsEndpoint,
            data: credit.toJson(),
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
        return CreditModel.fromJson(data);
      } else {
        throw ServerException('Error al crear crédito');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CreditModel> updateCredit(CreditModel credit) async {
    try {
      final response = await dio
          .put(
            '${ApiConstants.creditsEndpoint}/${credit.creditId}',
            data: credit.toJson(),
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
        return CreditModel.fromJson(data);
      } else {
        throw ServerException('Error al actualizar crédito');
      }
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> deleteCredit(int id) async {
    try {
      final response = await dio
          .delete(
            '${ApiConstants.creditsEndpoint}/$id',
            options: Options(
              sendTimeout: const Duration(seconds: ApiConstants.timeoutDuration),
              receiveTimeout:
                  const Duration(seconds: ApiConstants.timeoutDuration),
            ),
          )
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException('Error al eliminar crédito');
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
