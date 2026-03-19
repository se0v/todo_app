class TaskModel {
  final int id;
  final String title;
  final bool isResolved;

  TaskModel({
    required this.id,
    required this.title,
    required this.isResolved,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'isResolved': isResolved,
  };

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int, 
      title: json['title'] as String, 
      isResolved: json['isResolved'] as bool,);
  }

  TaskModel copyWith ({int? id, String? title, bool? isResolved}) {
    return TaskModel(
      id: id ?? this.id, 
      title: title ?? this.title, 
      isResolved: isResolved ?? this.isResolved,
      );
  }
  
}
