import 'package:todo_app/domain/entities/task_model.dart';


sealed class TasksState {}
class TasksLoading extends TasksState {}
class TasksLoaded extends TasksState { final List<TaskModel> tasks; TasksLoaded(this.tasks); }
class TasksError extends TasksState { final String message; TasksError(this.message); }