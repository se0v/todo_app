import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/core/di.dart';
import 'package:todo_app/data/models/task_hive_model.dart';
import 'package:todo_app/domain/repositories/tasks_repository.dart';
import 'package:todo_app/presentation/blocs/tasks/tasks_bloc.dart';
import 'package:todo_app/presentation/pages/todo_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  await Hive.initFlutter();
  Hive.registerAdapter(TaskHiveModelAdapter());
  await Hive.openBox<TaskHiveModel>('tasks');

  initSharedPrefs();
  //initHive();
  //initDrift();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TasksBloc(sl<TasksRepository>())),
      ], child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDooooooo',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      home: const TodoPage(),
    );
  }
}