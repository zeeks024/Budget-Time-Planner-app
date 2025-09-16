import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'schedule.g.dart';

@HiveType(typeId: 0)
class Schedule extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  DateTime startTime;

  @HiveField(4)
  DateTime endTime;

  @HiveField(5)
  SchedulePriority priority;

  @HiveField(6)
  bool isCompleted;

  @HiveField(7)
  String? category;

  @HiveField(8)
  DateTime createdAt;

  @HiveField(9)
  DateTime updatedAt;

  Schedule({
    String? id,
    required this.title,
    this.description = '',
    required this.startTime,
    required this.endTime,
    this.priority = SchedulePriority.medium,
    this.isCompleted = false,
    this.category,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Schedule copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    SchedulePriority? priority,
    bool? isCompleted,
    String? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Schedule(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  String toString() {
    return 'Schedule(id: $id, title: $title, startTime: $startTime, endTime: $endTime, priority: $priority, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Schedule && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

@HiveType(typeId: 1)
enum SchedulePriority {
  @HiveField(0)
  low,
  @HiveField(1)
  medium,
  @HiveField(2)
  high,
}

extension SchedulePriorityExtension on SchedulePriority {
  String get displayName {
    switch (this) {
      case SchedulePriority.low:
        return 'Low';
      case SchedulePriority.medium:
        return 'Medium';
      case SchedulePriority.high:
        return 'High';
    }
  }

  int get value {
    switch (this) {
      case SchedulePriority.low:
        return 1;
      case SchedulePriority.medium:
        return 2;
      case SchedulePriority.high:
        return 3;
    }
  }
}
