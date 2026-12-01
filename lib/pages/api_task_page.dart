
import 'package:flutter/material.dart';

import '../models/task_item.dart';
import '../services/task_api_service.dart';

class ApiTaskPage extends StatefulWidget {
  const ApiTaskPage({super.key});

  @override
  State<ApiTaskPage> createState() => _ApiTaskPageState();
}

class _ApiTaskPageState extends State<ApiTaskPage> {
  late Future<List<TaskItem>> futureTasks;

  @override
  void initState() {
    super.initState();
    futureTasks = TaskApiService().fetchTasks();
  }

  void reloadData() {
    setState(() {
      futureTasks = TaskApiService().fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),

      appBar: AppBar(
        title: const Text(
          'Data Tugas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,

        actions: [
          // Tombol Refresh
          IconButton(
            onPressed: reloadData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat Ulang',
          ),

          // Tombol Logout
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                '/login',
              );
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),

      body: FutureBuilder<List<TaskItem>>(
        future: futureTasks,
        builder: (context, snapshot) {

          // LOADING STATE
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 15),
                  Text('Sedang memuat data tugas...'),
                ],
              ),
            );
          }

          // ERROR STATE
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 65,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Data gagal dimuat.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Periksa koneksi internet kemudian coba lagi.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: reloadData,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final tasks = snapshot.data ?? [];

          // EMPTY STATE
          if (tasks.isEmpty) {
            return const Center(
              child: Text('Belum ada data tersedia.'),
            );
          }

          // DATA STATE
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              final selesai =
                  task.description == 'Status: selesai';

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: selesai
                        ? Colors.green.shade100
                        : Colors.orange.shade100,
                    child: Icon(
                      selesai
                          ? Icons.check
                          : Icons.assignment,
                      color: selesai
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ),

                  title: Text(
                    task.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(task.description),
                  ),

                  trailing: Text(
                    '#${task.id}',
                    style: const TextStyle(
                      color: Colors.black54,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
