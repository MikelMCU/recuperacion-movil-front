import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
import '../bloc/course_bloc.dart';
import '../widgets/course_card.dart';
import 'course_form_page.dart';

class CoursesListPage extends StatelessWidget {
  const CoursesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CourseBloc>()..add(GetAllCoursesEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cursos'),
          elevation: 0,
        ),
        body: BlocListener<CourseBloc, CourseState>(
          listener: (context, state) {
            if (state is CourseCreated || state is CourseUpdated || state is CourseDeleted) {
              context.read<CourseBloc>().add(GetAllCoursesEvent());
            }
          },
          child: BlocBuilder<CourseBloc, CourseState>(
            builder: (context, state) {
              if (state is CourseLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is CourseError) {
                return Center(child: Text(state.message));
              } else if (state is CourseLoaded) {
                if (state.courses.isEmpty) {
                  return const Center(child: Text('No hay cursos registrados'));
                }
                return ListView.builder(
                  itemCount: state.courses.length,
                  itemBuilder: (context, index) {
                    final course = state.courses[index];
                    return CourseCard(
                      course: course,
                      onEdit: () {
                        final bloc = context.read<CourseBloc>();
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (newContext) => BlocProvider.value(
                              value: bloc,
                              child: CourseFormPage(course: course),
                            ),
                          ),
                        );
                      },
                      onDelete: () {
                        context.read<CourseBloc>().add(DeleteCourseEvent(course.courseId!));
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
              final bloc = context.read<CourseBloc>();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (newContext) => BlocProvider.value(
                    value: bloc,
                    child: const CourseFormPage(),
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
