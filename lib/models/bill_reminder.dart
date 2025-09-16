import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'bill_reminder.g.dart';

@HiveType(typeId: 24)
class BillReminder extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  double amount;

  @HiveField(4)
  BillCategory category;

  @HiveField(5)
  DateTime dueDate;

  @HiveField(6)
  BillFrequency frequency;

  @HiveField(7)
  bool isRecurring;

  @HiveField(8)
  bool isPaid;

  @HiveField(9)
  DateTime? paidDate;

  @HiveField(10)
  int reminderDaysBefore;

  @HiveField(11)
  bool notificationEnabled;

  @HiveField(12)
  DateTime createdAt;

  @HiveField(13)
  DateTime updatedAt;

  BillReminder({
    String? id,
    required this.title,
    this.description = '',
    required this.amount,
    required this.category,
    required this.dueDate,
    this.frequency = BillFrequency.monthly,
    this.isRecurring = true,
    this.isPaid = false,
    this.paidDate,
    this.reminderDaysBefore = 3,
    this.notificationEnabled = true,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  int get daysUntilDue => dueDate.difference(DateTime.now()).inDays;
  bool get isOverdue => !isPaid && DateTime.now().isAfter(dueDate);
  bool get shouldRemind => daysUntilDue <= reminderDaysBefore && !isPaid;

  DateTime get nextDueDate {
    if (!isRecurring || isPaid) return dueDate;

    final now = DateTime.now();
    var next = dueDate;

    while (next.isBefore(now)) {
      switch (frequency) {
        case BillFrequency.weekly:
          next = next.add(const Duration(days: 7));
          break;
        case BillFrequency.monthly:
          next = DateTime(next.year, next.month + 1, next.day);
          break;
        case BillFrequency.quarterly:
          next = DateTime(next.year, next.month + 3, next.day);
          break;
        case BillFrequency.yearly:
          next = DateTime(next.year + 1, next.month, next.day);
          break;
      }
    }

    return next;
  }

  BillReminder copyWith({
    String? title,
    String? description,
    double? amount,
    BillCategory? category,
    DateTime? dueDate,
    BillFrequency? frequency,
    bool? isRecurring,
    bool? isPaid,
    DateTime? paidDate,
    int? reminderDaysBefore,
    bool? notificationEnabled,
  }) {
    return BillReminder(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      dueDate: dueDate ?? this.dueDate,
      frequency: frequency ?? this.frequency,
      isRecurring: isRecurring ?? this.isRecurring,
      isPaid: isPaid ?? this.isPaid,
      paidDate: paidDate ?? this.paidDate,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'amount': amount,
      'category': category.name,
      'dueDate': dueDate.toIso8601String(),
      'frequency': frequency.name,
      'isRecurring': isRecurring,
      'isPaid': isPaid,
      'paidDate': paidDate?.toIso8601String(),
      'reminderDaysBefore': reminderDaysBefore,
      'notificationEnabled': notificationEnabled,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory BillReminder.fromJson(Map<String, dynamic> json) {
    return BillReminder(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      amount: json['amount'],
      category:
          BillCategory.values.firstWhere((e) => e.name == json['category']),
      dueDate: DateTime.parse(json['dueDate']),
      frequency:
          BillFrequency.values.firstWhere((e) => e.name == json['frequency']),
      isRecurring: json['isRecurring'],
      isPaid: json['isPaid'],
      paidDate:
          json['paidDate'] != null ? DateTime.parse(json['paidDate']) : null,
      reminderDaysBefore: json['reminderDaysBefore'],
      notificationEnabled: json['notificationEnabled'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

@HiveType(typeId: 25)
enum BillCategory {
  @HiveField(0)
  education, // SPP, course fees
  @HiveField(1)
  housing, // kos, rent
  @HiveField(2)
  utilities, // internet, electricity
  @HiveField(3)
  transportation, // bike payment, gas
  @HiveField(4)
  subscription, // streaming, software
  @HiveField(5)
  insurance,
  @HiveField(6)
  other,
}

@HiveType(typeId: 26)
enum BillFrequency {
  @HiveField(0)
  weekly,
  @HiveField(1)
  monthly,
  @HiveField(2)
  quarterly,
  @HiveField(3)
  yearly,
}
