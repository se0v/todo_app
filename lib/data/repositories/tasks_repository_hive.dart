
import 'package:hive/hive.dart';
import 'package:todo_app/data/models/task_hive_model.dart';
import 'package:todo_app/domain/entities/task_model.dart';
import 'package:todo_app/domain/repositories/tasks_repository.dart';

class TasksRepositoryHive implements TasksRepository {
  final Box<TaskHiveModel> _box;

  TasksRepositoryHive(this._box);

  @override
  Future<List<TaskModel>> getAll() async {
    return _box.values.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> add(TaskModel task) async {
    final hiveTask = TaskHiveModel.fromEntity(task);
    await _box.put(task.id.toString(), hiveTask);
  }

  @override
  Future<void> update(TaskModel task) async {
    final key = task.id.toString();
    if (_box.containsKey(key)) {
    await _box.put(key, TaskHiveModel.fromEntity(task));
    }
  }

  @override
  Future<void> delete(int id) async {
    await _box.delete(id.toString());
  }

}