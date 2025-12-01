import 'package:flutter/material.dart';
import 'injection_container.dart';
import 'features/student/presentation/pages/students_list_page.dart';
import 'features/course/presentation/pages/courses_list_page.dart';
import 'features/credit/presentation/pages/credits_list_page.dart';

void main() {
  setupInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema Académico',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
      routes: {
        '/students': (context) => const StudentsListPage(),
        '/courses': (context) => const CoursesListPage(),
        '/credits': (context) => const CreditsListPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema Académico'),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Bienvenido al Sistema Académico',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _MenuButton(
              icon: Icons.person,
              label: 'Estudiantes',
              onPressed: () => Navigator.pushNamed(context, '/students'),
            ),
            const SizedBox(height: 16),
            _MenuButton(
              icon: Icons.school,
              label: 'Cursos',
              onPressed: () => Navigator.pushNamed(context, '/courses'),
            ),
            const SizedBox(height: 16),
            _MenuButton(
              icon: Icons.grade,
              label: 'Créditos',
              onPressed: () => Navigator.pushNamed(context, '/credits'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 28),
      label: Text(
        label,
        style: const TextStyle(fontSize: 16),
      ),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }
}
