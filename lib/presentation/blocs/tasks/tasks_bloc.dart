import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/domain/repositories/tasks_repository.dart';
import 'package:todo_app/presentation/blocs/tasks/tasks_event.dart';
import 'package:todo_app/presentation/blocs/tasks/tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  final TasksRepository repository;
  TasksBloc(this.repository) : super(TasksLoading()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<ToggleTask>(_onToggleTask);
    on<DeleteTask>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(event, emit) async {
    try {
      final tasks = await repository.getAll();
      emit(TasksLoaded(tasks));
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> _onAddTask(AddTask event, emit) async {
    await repository.add(event.task);
    add(LoadTasks());
  }

  Future<void> _onToggleTask(ToggleTask event, emit) async {
    await repository.update(event.task);
    add(LoadTasks());
  }

  Future<void> _onDeleteTask(DeleteTask event, emit) async {
    await repository.delete(event.id);
    add(LoadTasks());
  }
}