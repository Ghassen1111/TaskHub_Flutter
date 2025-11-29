enum TaskPriority { low, medium, high }

enum TaskStatus { todo, inProgress, completed }

class TaskModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final TaskPriority priority;
  final TaskStatus status;
  final DateTime dueDate;
  final String category;
  final List<String> assignedTo;
  final DateTime createdAt;

  TaskModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.dueDate,
    required this.category,
    this.assignedTo = const [],
    required this.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      priority: TaskPriority.values[json['priority'] ?? 0],
      status: TaskStatus.values[json['status'] ?? 0],
      dueDate: DateTime.parse(json['dueDate']),
      category: json['category'] ?? '',
      assignedTo: List<String>.from(json['assignedTo'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'priority': priority.index,
      'status': status.index,
      'dueDate': dueDate.toIso8601String(),
      'category': category,
      'assignedTo': assignedTo,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
