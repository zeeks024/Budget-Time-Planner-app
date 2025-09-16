import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'assignment.g.dart';

@HiveType(typeId: 27)
class Assignment extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String subject;

  @HiveField(4)
  AssignmentType type;

  @HiveField(5)
  DateTime dueDate;

  @HiveField(6)
  AssignmentPriority priority;

  @HiveField(7)
  AssignmentStatus status;

  @HiveField(8)
  double progressPercentage;

  @HiveField(9)
  int estimatedHours;

  @HiveField(10)
  int spentHours;

  @HiveField(11)
  String? attachmentPath;

  @HiveField(12)
  double? grade;

  @HiveField(13)
  String? feedback;

  @HiveField(14)
  DateTime createdAt;

  @HiveField(15)
  DateTime updatedAt;

  Assignment({
    String? id,
    required this.title,
    this.description = '',
    required this.subject,
    required this.type,
    required this.dueDate,
    this.priority = AssignmentPriority.medium,
    this.status = AssignmentStatus.notStarted,
    this.progressPercentage = 0.0,
    this.estimatedHours = 1,
    this.spentHours = 0,
    this.attachmentPath,
    this.grade,
    this.feedback,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  int get daysUntilDue => dueDate.difference(DateTime.now()).inDays;
  bool get isOverdue =>
      DateTime.now().isAfter(dueDate) && status != AssignmentStatus.completed;
  bool get isCompleted => status == AssignmentStatus.completed;
  int get remainingHours => estimatedHours - spentHours;

  Assignment copyWith({
    String? title,
    String? description,
    String? subject,
    AssignmentType? type,
    DateTime? dueDate,
    AssignmentPriority? priority,
    AssignmentStatus? status,
    double? progressPercentage,
    int? estimatedHours,
    int? spentHours,
    String? attachmentPath,
    double? grade,
    String? feedback,
  }) {
    return Assignment(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      subject: subject ?? this.subject,
      type: type ?? this.type,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      progressPercentage: progressPercentage ?? this.progressPercentage,
      estimatedHours: estimatedHours ?? this.estimatedHours,
      spentHours: spentHours ?? this.spentHours,
      attachmentPath: attachmentPath ?? this.attachmentPath,
      grade: grade ?? this.grade,
      feedback: feedback ?? this.feedback,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'subject': subject,
      'type': type.name,
      'dueDate': dueDate.toIso8601String(),
      'priority': priority.name,
      'status': status.name,
      'progressPercentage': progressPercentage,
      'estimatedHours': estimatedHours,
      'spentHours': spentHours,
      'attachmentPath': attachmentPath,
      'grade': grade,
      'feedback': feedback,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      subject: json['subject'],
      type: AssignmentType.values.firstWhere((e) => e.name == json['type']),
      dueDate: DateTime.parse(json['dueDate']),
      priority: AssignmentPriority.values
          .firstWhere((e) => e.name == json['priority']),
      status:
          AssignmentStatus.values.firstWhere((e) => e.name == json['status']),
      progressPercentage: json['progressPercentage'],
      estimatedHours: json['estimatedHours'],
      spentHours: json['spentHours'],
      attachmentPath: json['attachmentPath'],
      grade: json['grade'],
      feedback: json['feedback'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

@HiveType(typeId: 28)
enum AssignmentType {
  @HiveField(0)
  homework,
  @HiveField(1)
  project,
  @HiveField(2)
  essay,
  @HiveField(3)
  presentation,
  @HiveField(4)
  research,
  @HiveField(5)
  lab,
  @HiveField(6)
  quiz,
  @HiveField(7)
  other,
}

@HiveType(typeId: 29)
enum AssignmentPriority {
  @HiveField(0)
  low,
  @HiveField(1)
  medium,
  @HiveField(2)
  high,
  @HiveField(3)
  urgent,
}

@HiveType(typeId: 30)
enum AssignmentStatus {
  @HiveField(0)
  notStarted,
  @HiveField(1)
  inProgress,
  @HiveField(2)
  underReview,
  @HiveField(3)
  completed,
  @HiveField(4)
  submitted,
}
