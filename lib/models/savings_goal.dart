import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'savings_goal.g.dart';

@HiveType(typeId: 22)
class SavingsGoal extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  double targetAmount;

  @HiveField(4)
  double currentAmount;

  @HiveField(5)
  DateTime targetDate;

  @HiveField(6)
  SavingsGoalPriority priority;

  @HiveField(7)
  String? iconName;

  @HiveField(8)
  int? colorValue;

  @HiveField(9)
  bool isCompleted;

  @HiveField(10)
  DateTime createdAt;

  @HiveField(11)
  DateTime updatedAt;

  SavingsGoal({
    String? id,
    required this.title,
    this.description = '',
    required this.targetAmount,
    this.currentAmount = 0.0,
    required this.targetDate,
    this.priority = SavingsGoalPriority.medium,
    this.iconName,
    this.colorValue,
    this.isCompleted = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  double get remainingAmount => targetAmount - currentAmount;
  double get progressPercentage =>
      targetAmount > 0 ? currentAmount / targetAmount : 0.0;
  int get daysRemaining => targetDate.difference(DateTime.now()).inDays;
  double get dailySavingsRequired =>
      daysRemaining > 0 ? remainingAmount / daysRemaining : 0.0;

  SavingsGoal copyWith({
    String? title,
    String? description,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    SavingsGoalPriority? priority,
    String? iconName,
    int? colorValue,
    bool? isCompleted,
  }) {
    return SavingsGoal(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
      priority: priority ?? this.priority,
      iconName: iconName ?? this.iconName,
      colorValue: colorValue ?? this.colorValue,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'targetDate': targetDate.toIso8601String(),
      'priority': priority.name,
      'iconName': iconName,
      'colorValue': colorValue,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SavingsGoal.fromJson(Map<String, dynamic> json) {
    return SavingsGoal(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      targetAmount: json['targetAmount'],
      currentAmount: json['currentAmount'],
      targetDate: DateTime.parse(json['targetDate']),
      priority: SavingsGoalPriority.values
          .firstWhere((e) => e.name == json['priority']),
      iconName: json['iconName'],
      colorValue: json['colorValue'],
      isCompleted: json['isCompleted'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

@HiveType(typeId: 23)
enum SavingsGoalPriority {
  @HiveField(0)
  low,
  @HiveField(1)
  medium,
  @HiveField(2)
  high,
}
