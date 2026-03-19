import 'package:hive/hive.dart';
import 'package:todo_app/domain/entities/task_model.dart';

part 'task_hive_model.g.dart';

@HiveType(typeId: 1)
class TaskHiveModel {
  @HiveField(0) final int id;
  @HiveField(1) final String title;
  @HiveField(2) final bool isResolved;

  TaskHiveModel({required this.id, required this.title, required this.isResolved});

  TaskModel toEntity() => TaskModel(id: id, title: title, isResolved: isResolved);
  factory TaskHiveModel.fromEntity(TaskModel entity) =>
      TaskHiveModel(id: entity.id, title: entity.title, isResolved: entity.isResolved);
}