import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
import '../bloc/student_bloc.dart';
import '../widgets/student_card.dart';
import 'student_form_page.dart';

class StudentsListPage extends StatelessWidget {
  const StudentsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<StudentBloc>()..add(GetAllStudentsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Estudiantes'),
          elevation: 0,
        ),
        body: BlocListener<StudentBloc, StudentState>(
          listener: (context, state) {
            if (state is StudentCreated || state is StudentUpdated || state is StudentDeleted) {
              context.read<StudentBloc>().add(GetAllStudentsEvent());
            }
          },
          child: BlocBuilder<StudentBloc, StudentState>(
            builder: (context, state) {
              if (state is StudentLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is StudentError) {
                return Center(child: Text(state.message));
              } else if (state is StudentLoaded) {
                if (state.students.isEmpty) {
                  return const Center(child: Text('No hay estudiantes registrados'));
                }
                return ListView.builder(
                  itemCount: state.students.length,
                  itemBuilder: (context, index) {
                    final student = state.students[index];
                    return StudentCard(
                      student: student,
                      onEdit: () {
                        final bloc = context.read<StudentBloc>();
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (newContext) => BlocProvider.value(
                              value: bloc,
                              child: StudentFormPage(student: student),
                            ),
                          ),
                        );
                      },
                      onDelete: () {
                        context.read<StudentBloc>().add(DeleteStudentEvent(student.studentId!));
                      },
                    );
                  },
                );
              }
              return const Center(child: Text('Iniciando...'));
            },
          ),
        ),
        floatingActionButton: Builder(
          builder: (context) => FloatingActionButton(
            onPressed: () {
              final bloc = context.read<StudentBloc>();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (newContext) => BlocProvider.value(
                    value: bloc,
                    child: const StudentFormPage(),
                  ),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}