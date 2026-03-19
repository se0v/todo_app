
import 'package:drift/drift.dart';
import 'package:todo_app/data/database/app_database.dart';
import 'package:todo_app/domain/entities/task_model.dart';
import 'package:todo_app/domain/repositories/tasks_repository.dart';

class TasksRepositoryDrift implements TasksRepository {
  final AppDatabase _db;

  TasksRepositoryDrift(this._db);

  @override
  Future<List<TaskModel>> getAll() async {
    final rows = await _db.select(_db.tasks).get();
    return rows.map((r) => TaskModel(id: r.id, title: r.title, isResolved: r.isResolved)).toList();
  }

  @override
  Future<void> add(TaskModel task) async {
    await _db.into(_db.tasks).insert(TasksCompanion(
      id: Value(task.id),
      title: Value(task.title),
      isResolved: Value(task.isResolved),
    ));
  }

  @override
  Future<void> update(TaskModel task) async {
    await _db.update(_db.tasks).replace(
      TasksCompanion(
    id: Value(task.id),
    title: Value(task.title),
    isResolved: Value(task.isResolved),
  ),
    );
  }

  @override
  Future<void> delete(int id) async {
    _db.delete(_db.tasks).where((t) => t.id.equals(id));
  }
}