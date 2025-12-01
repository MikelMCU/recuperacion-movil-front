import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/credit.dart';
import '../bloc/credit_bloc.dart';

class CreditFormPage extends StatefulWidget {
  final Credit? credit;

  const CreditFormPage({
    super.key,
    this.credit,
  });

  @override
  State<CreditFormPage> createState() => _CreditFormPageState();
}

class _CreditFormPageState extends State<CreditFormPage> {
  late TextEditingController _studentIdController;
  late TextEditingController _courseIdController;
  late TextEditingController _gradeController;
  late TextEditingController _attemptController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _studentIdController =
        TextEditingController(text: widget.credit?.studentId.toString() ?? '');
    _courseIdController =
        TextEditingController(text: widget.credit?.courseId.toString() ?? '');
    _gradeController =
        TextEditingController(text: widget.credit?.grade.toString() ?? '');
    _attemptController =
        TextEditingController(text: widget.credit?.attempt.toString() ?? '1');
  }

  @override
  void dispose() {
    _studentIdController.dispose();
    _courseIdController.dispose();
    _gradeController.dispose();
    _attemptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.credit == null ? 'Nuevo Crédito' : 'Editar Crédito'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _studentIdController,
                  decoration: InputDecoration(
                    labelText: 'ID del Estudiante',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.person),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'El ID del estudiante es requerido';
                    }
                    if (int.tryParse(value!) == null) {
                      return 'Debe ser un número válido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _courseIdController,
                  decoration: InputDecoration(
                    labelText: 'ID del Curso',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.school),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'El ID del curso es requerido';
                    }
                    if (int.tryParse(value!) == null) {
                      return 'Debe ser un número válido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _gradeController,
                  decoration: InputDecoration(
                    labelText: 'Calificación (0.0 - 5.0)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.grade),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'La calificación es requerida';
                    }
                    final grade = double.tryParse(value!);
                    if (grade == null) {
                      return 'Debe ser un número válido';
                    }
                    if (grade < 0 || grade > 5) {
                      return 'La calificación debe estar entre 0 y 5';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _attemptController,
                  decoration: InputDecoration(
                    labelText: 'Intento',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.repeat),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'El intento es requerido';
                    }
                    if (int.tryParse(value!) == null) {
                      return 'Debe ser un número válido';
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
                    label: Text(widget.credit == null ? 'Crear' : 'Actualizar'),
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
      final credit = Credit(
        creditId: widget.credit?.creditId,
        studentId: int.parse(_studentIdController.text),
        courseId: int.parse(_courseIdController.text),
        grade: double.parse(_gradeController.text),
        attempt: int.parse(_attemptController.text),
      );

      if (widget.credit == null) {
        context.read<CreditBloc>().add(CreateCreditEvent(credit));
      } else {
        context.read<CreditBloc>().add(UpdateCreditEvent(credit));
      }
      Navigator.pop(context);
    }
  }
}
