import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/data/database/app_database.dart';
import 'package:todo_app/data/models/task_hive_model.dart';
import 'package:todo_app/data/repositories/tasks_repository_drift.dart';
import 'package:todo_app/data/repositories/tasks_repository_hive.dart';
import 'package:todo_app/data/repositories/tasks_repository_shared_prefs.dart';
import 'package:todo_app/domain/repositories/tasks_repository.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void initSharedPrefs() {
  final prefs = sl<SharedPreferences>();
  sl.registerSingleton<TasksRepository>(TasksRepositorySharedPrefs(prefs));
}

void initHive() {
  final box = Hive.box<TaskHiveModel>('tasks');
  sl.registerSingleton<TasksRepository>(TasksRepositoryHive(box));
}

void initDrift() {
  final db = AppDatabase();
  sl.registerSingleton<TasksRepository>(TasksRepositoryDrift(db));
}