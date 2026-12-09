import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/api/generated/tasks_api.swagger.dart';
import 'package:tasks_app/features/tasks/tasks_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_page.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';

// The Android emulator reaches this computer's localhost at 10.0.2.2:
// flutter run --dart-define=API_URL=http://10.0.2.2:5080
const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:5080',
);

void main() {
  final api = TasksApi.create(baseUrl: Uri.parse(apiUrl));

  runApp(
    MaterialApp(
      title: 'Tasks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple),
      home: BlocProvider(
        create: (context) => TasksCubit(TasksRepository(api))..load(),
        child: const TasksPage(),
      ),
    ),
  );
}
