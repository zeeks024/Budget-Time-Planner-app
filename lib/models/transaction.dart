import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'transaction.g.dart';

@HiveType(typeId: 2)
class Transaction extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  double amount;

  @HiveField(4)
  TransactionType type;

  @HiveField(5)
  TransactionCategory category;

  @HiveField(6)
  DateTime date;

  @HiveField(7)
  DateTime createdAt;

  @HiveField(8)
  DateTime updatedAt;

  Transaction({
    String? id,
    required this.title,
    this.description = '',
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Transaction copyWith({
    String? id,
    String? title,
    String? description,
    double? amount,
    TransactionType? type,
    TransactionCategory? category,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  String toString() {
    return 'Transaction(id: $id, title: $title, amount: $amount, type: $type, category: $category, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Transaction && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

@HiveType(typeId: 3)
enum TransactionType {
  @HiveField(0)
  income,
  @HiveField(1)
  expense,
}

@HiveType(typeId: 4)
enum TransactionCategory {
  // Income categories
  @HiveField(0)
  salary,
  @HiveField(1)
  freelance,
  @HiveField(2)
  investment,
  @HiveField(3)
  gift,
  @HiveField(4)
  other,

  // Expense categories
  @HiveField(5)
  food,
  @HiveField(6)
  transportation,
  @HiveField(7)
  entertainment,
  @HiveField(8)
  shopping,
  @HiveField(9)
  health,
  @HiveField(10)
  education,
  @HiveField(11)
  bills,
  @HiveField(12)
  savings,
}

extension TransactionTypeExtension on TransactionType {
  String get displayName {
    switch (this) {
      case TransactionType.income:
        return 'Income';
      case TransactionType.expense:
        return 'Expense';
    }
  }
}

extension TransactionCategoryExtension on TransactionCategory {
  String get displayName {
    switch (this) {
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.freelance:
        return 'Freelance';
      case TransactionCategory.investment:
        return 'Investment';
      case TransactionCategory.gift:
        return 'Gift';
      case TransactionCategory.other:
        return 'Other';
      case TransactionCategory.food:
        return 'Food';
      case TransactionCategory.transportation:
        return 'Transportation';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.health:
        return 'Health';
      case TransactionCategory.education:
        return 'Education';
      case TransactionCategory.bills:
        return 'Bills';
      case TransactionCategory.savings:
        return 'Savings';
    }
  }

  bool get isIncome {
    return [
      TransactionCategory.salary,
      TransactionCategory.freelance,
      TransactionCategory.investment,
      TransactionCategory.gift,
      TransactionCategory.other,
    ].contains(this);
  }

  bool get isExpense => !isIncome;

  TransactionType get type =>
      isIncome ? TransactionType.income : TransactionType.expense;
}
