import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/domain/entities/task_model.dart';
import 'package:todo_app/presentation/blocs/tasks/tasks_bloc.dart';
import 'package:todo_app/presentation/blocs/tasks/tasks_event.dart';
import 'package:todo_app/presentation/blocs/tasks/tasks_state.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TODO')),
      body: BlocBuilder<TasksBloc, TasksState>(
        builder: (context, state) {
          if (state is TasksLoading) return const Center(child: CircularProgressIndicator());
          if (state is TasksError) return Center(child: Text('Error: ${state.message}'));
          if (state is TasksLoaded) {
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return CheckboxListTile(
                  title: Text(task.title),
                  value: task.isResolved,
                  onChanged: (value) {
                    context.read<TasksBloc>().add(ToggleTask(task.copyWith(isResolved: value ?? false)));
                  },
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Новая задача'),
        content: TextField(
          controller: controller,
          onSubmitted: (_) {
            final title = controller.text.trim();
            if (title.isNotEmpty) {
              final id = DateTime.now().millisecondsSinceEpoch;
              context.read<TasksBloc>().add(AddTask(TaskModel(id: id, title: title, isResolved: false)));
              Navigator.pop(context);
            }
          },
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Отмена')),
        ],
      ),
    );
  }
}