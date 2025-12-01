import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/student_model.dart';

abstract class StudentRemoteDataSource {
  Future<List<StudentModel>> getAllStudents();
  Future<StudentModel> getStudentById(int id);
  Future<StudentModel> createStudent(StudentModel student); // Cambiado a StudentModel
  Future<StudentModel> updateStudent(StudentModel student); // Agregado
  Future<void> deleteStudent(int id);
}

class StudentRemoteDataSourceImpl implements StudentRemoteDataSource {
  final http.Client client;

  StudentRemoteDataSourceImpl({required this.client});

  @override
  Future<List<StudentModel>> getAllStudents() async {
    final uri = Uri.parse(ApiConstants.studentsEndpoint);
    try {
      final response = await client.get(
        uri,
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => StudentModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error del servidor: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException('Error de conexión: $e');
    }
  }

  @override
  Future<StudentModel> getStudentById(int id) async {
    final uri = Uri.parse('${ApiConstants.studentsEndpoint}/$id');
    try {
      final response = await client.get(uri, headers: {'Content-Type': 'application/json'});
      if (response.statusCode == 200) {
        return StudentModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException('Estudiante no encontrado');
      }
    } catch (e) {
      throw ServerException('Error al buscar estudiante: $e');
    }
  }

  // CORREGIDO: Ahora devuelve el modelo creado
  @override
  Future<StudentModel> createStudent(StudentModel student) async {
    final uri = Uri.parse(ApiConstants.studentsEndpoint);
    
    // Eliminamos el ID para crear (si el backend lo genera auto)
    // Ojo: Asegúrate que tu toJson() maneje esto.
    final response = await client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(student.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return StudentModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('Error al crear estudiante');
    }
  }

  // NUEVO: Agregado el método de actualización
  @override
  Future<StudentModel> updateStudent(StudentModel student) async {
    // Asumiendo que el endpoint es /students/{id}
    final uri = Uri.parse('${ApiConstants.studentsEndpoint}/${student.studentId}');
    
    final response = await client.put(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(student.toJson()),
    );

    if (response.statusCode == 200) {
      return StudentModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException('Error al actualizar estudiante');
    }
  }

  @override
  Future<void> deleteStudent(int id) async {
    final uri = Uri.parse('${ApiConstants.studentsEndpoint}/$id');
    final response = await client.delete(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw ServerException('Error al eliminar estudiante');
    }
  }
}