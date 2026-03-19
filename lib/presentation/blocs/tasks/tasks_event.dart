import 'package:todo_app/domain/entities/task_model.dart';

sealed class TasksEvent {}
class LoadTasks extends TasksEvent {}
class AddTask extends TasksEvent { final TaskModel task; AddTask(this.task); }
class ToggleTask extends TasksEvent { final TaskModel task; ToggleTask(this.task); }
class DeleteTask extends TasksEvent { final int id; DeleteTask(this.id); }