import 'package:todo_app/domain/entities/task_model.dart';

abstract class TasksRepository {
  Future<List<TaskModel>> getAll();
  Future<void> add(TaskModel task);
  Future<void> update(TaskModel task);
  Future<void> delete(int id);
}