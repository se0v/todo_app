import 'dart:convert';

import 'package:todo_app/domain/entities/task_model.dart';
import 'package:todo_app/domain/repositories/tasks_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TasksRepositorySharedPrefs implements TasksRepository {
  static const _key = 'tasks';
  final SharedPreferences _prefs;

  TasksRepositorySharedPrefs(this._prefs);
  
  @override
  Future<void> add(TaskModel task) async {
    final tasks = await getAll();
    tasks.add(task);
    await _save(tasks);
  }

  @override
  Future<void> delete(int id) async {
    final tasks = await getAll();
    tasks.removeWhere((t) => t.id == id);
    await _save(tasks);
  }

  @override
  Future<List<TaskModel>> getAll() async {
    final jsonString = _prefs.getString(_key);
    if (jsonString == null) return [];
    final List<dynamic> list = (json.decode(jsonString) as List<dynamic>);
    return list.map((e) => TaskModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> update(TaskModel task) async {
    final tasks = await getAll();
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      await _save(tasks);
    }
  }
  Future<void> _save(List<TaskModel> tasks) async {
    final jsonString = json.encode(tasks.map((t) => t.toJson()).toList());
    await _prefs.setString(_key, jsonString);
  }
}