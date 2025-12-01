import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/course.dart';
import '../bloc/course_bloc.dart';

class CourseFormPage extends StatefulWidget {
  final Course? course;

  const CourseFormPage({
    super.key,
    this.course,
  });

  @override
  State<CourseFormPage> createState() => _CourseFormPageState();
}

class _CourseFormPageState extends State<CourseFormPage> {
  late TextEditingController _nameController;
  late TextEditingController _teacherController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.course?.name ?? '');
    _teacherController = TextEditingController(text: widget.course?.teacher ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _teacherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.course == null ? 'Nuevo Curso' : 'Editar Curso'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Nombre del Curso',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.school),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'El nombre del curso es requerido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _teacherController,
                  decoration: InputDecoration(
                    labelText: 'Profesor',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'El nombre del profesor es requerido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.save),
                    label: Text(widget.course == null ? 'Crear' : 'Actualizar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final course = Course(
        courseId: widget.course?.courseId,
        name: _nameController.text,
        teacher: _teacherController.text,
      );

      if (widget.course == null) {
        context.read<CourseBloc>().add(CreateCourseEvent(course));
      } else {
        context.read<CourseBloc>().add(UpdateCourseEvent(course));
      }
      Navigator.pop(context);
    }
  }
}
