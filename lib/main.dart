
import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/api_task_page.dart';

void main() {
  runApp(const DataTugasApp());
}

class DataTugasApp extends StatelessWidget {
  const DataTugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Tugas',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const ApiTaskPage(),
      },
    );
  }
}
