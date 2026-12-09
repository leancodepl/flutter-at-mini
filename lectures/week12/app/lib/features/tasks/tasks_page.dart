import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/task.dart';
import 'package:tasks_app/features/tasks/tasks_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_state.dart';

class const TasksPage({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: Column(
        children: [
          const _NewTaskField(),
          Expanded(
            child: BlocBuilder<TasksCubit, TasksState>(
              builder: (context, state) => switch (state) {
                TasksStateLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                TasksStateLoaded(:final tasks) => _TaskList(tasks),
                TasksStateError(:final error) => _ErrorMessage(error),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class const _NewTaskField() extends StatefulWidget {
  @override
  State<_NewTaskField> createState() => _NewTaskFieldState();
}

class _NewTaskFieldState() extends State<_NewTaskField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _controller.text.trim();
    if (title.isEmpty) {
      return;
    }
    _controller.clear();
    await context.read<TasksCubit>().addTask(title);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          labelText: 'New task',
          border: const OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: const Icon(Icons.add),
            onPressed: _submit,
          ),
        ),
        onSubmitted: (_) => _submit(),
      ),
    );
  }
}

class const _TaskList(final List<Task> _tasks) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (final task in _tasks)
          CheckboxListTile(
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(task.title),
            subtitle: switch (task.completedAt) {
              final completedAt? => Text(
                'Completed at ${TimeOfDay.fromDateTime(completedAt.toLocal()).format(context)}',
              ),
              null => null,
            },
            value: task.isDone,
            // The API can complete a task but not reopen it.
            onChanged: task.isDone
                ? null
                : (_) => context.read<TasksCubit>().completeTask(task.id),
          ),
      ],
    );
  }
}

class const _ErrorMessage(final Object _error) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$_error', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.read<TasksCubit>().load(),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
