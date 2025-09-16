import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'exam.g.dart';

@HiveType(typeId: 31)
class Exam extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String subject;

  @HiveField(3)
  ExamType type;

  @HiveField(4)
  DateTime examDate;

  @HiveField(5)
  String location;

  @HiveField(6)
  int duration; // in minutes

  @HiveField(7)
  double? grade;

  @HiveField(8)
  String? notes;

  @HiveField(9)
  ExamStatus status;

  @HiveField(10)
  int studyHoursPlanned;

  @HiveField(11)
  int studyHoursCompleted;

  @HiveField(12)
  DateTime createdAt;

  @HiveField(13)
  DateTime updatedAt;

  Exam({
    String? id,
    required this.title,
    required this.subject,
    required this.type,
    required this.examDate,
    this.location = '',
    this.duration = 120, // default 2 hours
    this.grade,
    this.notes,
    this.status = ExamStatus.scheduled,
    this.studyHoursPlanned = 10,
    this.studyHoursCompleted = 0,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  int get daysUntilExam => examDate.difference(DateTime.now()).inDays;
  bool get isPast => DateTime.now().isAfter(examDate);
  double get studyProgress =>
      studyHoursPlanned > 0 ? studyHoursCompleted / studyHoursPlanned : 0.0;
  int get remainingStudyHours => studyHoursPlanned - studyHoursCompleted;

  Exam copyWith({
    String? title,
    String? subject,
    ExamType? type,
    DateTime? examDate,
    String? location,
    int? duration,
    double? grade,
    String? notes,
    ExamStatus? status,
    int? studyHoursPlanned,
    int? studyHoursCompleted,
  }) {
    return Exam(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      type: type ?? this.type,
      examDate: examDate ?? this.examDate,
      location: location ?? this.location,
      duration: duration ?? this.duration,
      grade: grade ?? this.grade,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      studyHoursPlanned: studyHoursPlanned ?? this.studyHoursPlanned,
      studyHoursCompleted: studyHoursCompleted ?? this.studyHoursCompleted,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'type': type.name,
      'examDate': examDate.toIso8601String(),
      'location': location,
      'duration': duration,
      'grade': grade,
      'notes': notes,
      'status': status.name,
      'studyHoursPlanned': studyHoursPlanned,
      'studyHoursCompleted': studyHoursCompleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'],
      title: json['title'],
      subject: json['subject'],
      type: ExamType.values.firstWhere((e) => e.name == json['type']),
      examDate: DateTime.parse(json['examDate']),
      location: json['location'],
      duration: json['duration'],
      grade: json['grade'],
      notes: json['notes'],
      status: ExamStatus.values.firstWhere((e) => e.name == json['status']),
      studyHoursPlanned: json['studyHoursPlanned'],
      studyHoursCompleted: json['studyHoursCompleted'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

@HiveType(typeId: 32)
enum ExamType {
  @HiveField(0)
  quiz,
  @HiveField(1)
  midterm,
  @HiveField(2)
  finalExam,
  @HiveField(3)
  practical,
  @HiveField(4)
  oral,
  @HiveField(5)
  project,
}

@HiveType(typeId: 33)
enum ExamStatus {
  @HiveField(0)
  scheduled,
  @HiveField(1)
  completed,
  @HiveField(2)
  missed,
  @HiveField(3)
  cancelled,
}
