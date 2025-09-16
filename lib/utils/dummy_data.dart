import '../models/schedule.dart';
import '../models/transaction.dart';
import '../services/hive_service.dart';

class DummyData {
  static Future<void> initializeDummyData() async {
    await _initializeSchedules();
    await _initializeTransactions();
  }

  static Future<void> _initializeSchedules() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final schedules = [
      // Today's schedules
      Schedule(
        title: 'Morning Exercise',
        description: 'Jogging in the park',
        startTime: today.add(const Duration(hours: 6)),
        endTime: today.add(const Duration(hours: 7)),
        priority: SchedulePriority.high,
        category: 'Health',
      ),
      Schedule(
        title: 'Team Meeting',
        description: 'Weekly team sync and project updates',
        startTime: today.add(const Duration(hours: 9)),
        endTime: today.add(const Duration(hours: 10, minutes: 30)),
        priority: SchedulePriority.high,
        category: 'Work',
      ),
      Schedule(
        title: 'Lunch Break',
        description: 'Have lunch with colleagues',
        startTime: today.add(const Duration(hours: 12)),
        endTime: today.add(const Duration(hours: 13)),
        priority: SchedulePriority.medium,
        category: 'Personal',
      ),
      Schedule(
        title: 'Code Review',
        description: 'Review pull requests and provide feedback',
        startTime: today.add(const Duration(hours: 14)),
        endTime: today.add(const Duration(hours: 15, minutes: 30)),
        priority: SchedulePriority.high,
        category: 'Work',
      ),
      Schedule(
        title: 'Grocery Shopping',
        description: 'Buy groceries for the week',
        startTime: today.add(const Duration(hours: 17)),
        endTime: today.add(const Duration(hours: 18)),
        priority: SchedulePriority.medium,
        category: 'Personal',
      ),

      // Tomorrow's schedules
      Schedule(
        title: 'Doctor Appointment',
        description: 'Regular health checkup',
        startTime: today.add(const Duration(days: 1, hours: 8)),
        endTime: today.add(const Duration(days: 1, hours: 9)),
        priority: SchedulePriority.high,
        category: 'Health',
      ),
      Schedule(
        title: 'Project Presentation',
        description: 'Present project progress to stakeholders',
        startTime: today.add(const Duration(days: 1, hours: 10)),
        endTime: today.add(const Duration(days: 1, hours: 11, minutes: 30)),
        priority: SchedulePriority.high,
        category: 'Work',
      ),
      Schedule(
        title: 'Study Session',
        description: 'Study Flutter development',
        startTime: today.add(const Duration(days: 1, hours: 19)),
        endTime: today.add(const Duration(days: 1, hours: 21)),
        priority: SchedulePriority.medium,
        category: 'Education',
      ),

      // This week's schedules
      Schedule(
        title: 'Weekend Trip Planning',
        description: 'Plan weekend getaway with family',
        startTime: today.add(const Duration(days: 2, hours: 10)),
        endTime: today.add(const Duration(days: 2, hours: 12)),
        priority: SchedulePriority.low,
        category: 'Personal',
      ),
      Schedule(
        title: 'Car Service',
        description: 'Regular car maintenance',
        startTime: today.add(const Duration(days: 3, hours: 14)),
        endTime: today.add(const Duration(days: 3, hours: 16)),
        priority: SchedulePriority.medium,
        category: 'Personal',
      ),
    ];

    for (final schedule in schedules) {
      await HiveService.addSchedule(schedule);
    }
  }

  static Future<void> _initializeTransactions() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final transactions = [
      // Today's transactions
      Transaction(
        title: 'Salary',
        description: 'Monthly salary payment',
        amount: 8000000,
        type: TransactionType.income,
        category: TransactionCategory.salary,
        date: today,
      ),
      Transaction(
        title: 'Coffee',
        description: 'Morning coffee at cafe',
        amount: 25000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        date: today,
      ),
      Transaction(
        title: 'Bus Fare',
        description: 'Transportation to office',
        amount: 10000,
        type: TransactionType.expense,
        category: TransactionCategory.transportation,
        date: today,
      ),
      Transaction(
        title: 'Lunch',
        description: 'Lunch at restaurant',
        amount: 50000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        date: today,
      ),

      // Yesterday's transactions
      Transaction(
        title: 'Freelance Project',
        description: 'Payment for freelance work',
        amount: 1500000,
        type: TransactionType.income,
        category: TransactionCategory.freelance,
        date: today.subtract(const Duration(days: 1)),
      ),
      Transaction(
        title: 'Grocery Shopping',
        description: 'Weekly groceries',
        amount: 200000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        date: today.subtract(const Duration(days: 1)),
      ),
      Transaction(
        title: 'Movie Tickets',
        description: 'Cinema tickets for 2',
        amount: 80000,
        type: TransactionType.expense,
        category: TransactionCategory.entertainment,
        date: today.subtract(const Duration(days: 1)),
      ),

      // This week's transactions
      Transaction(
        title: 'Electric Bill',
        description: 'Monthly electricity bill',
        amount: 150000,
        type: TransactionType.expense,
        category: TransactionCategory.bills,
        date: today.subtract(const Duration(days: 2)),
      ),
      Transaction(
        title: 'Online Course',
        description: 'Flutter development course',
        amount: 300000,
        type: TransactionType.expense,
        category: TransactionCategory.education,
        date: today.subtract(const Duration(days: 3)),
      ),
      Transaction(
        title: 'Book Purchase',
        description: 'Programming books',
        amount: 120000,
        type: TransactionType.expense,
        category: TransactionCategory.education,
        date: today.subtract(const Duration(days: 4)),
      ),
      Transaction(
        title: 'Gift for Friend',
        description: 'Birthday gift',
        amount: 100000,
        type: TransactionType.expense,
        category: TransactionCategory.shopping,
        date: today.subtract(const Duration(days: 5)),
      ),
      Transaction(
        title: 'Investment Return',
        description: 'Monthly investment dividend',
        amount: 500000,
        type: TransactionType.income,
        category: TransactionCategory.investment,
        date: today.subtract(const Duration(days: 6)),
      ),

      // This month's transactions
      Transaction(
        title: 'Internet Bill',
        description: 'Monthly internet subscription',
        amount: 400000,
        type: TransactionType.expense,
        category: TransactionCategory.bills,
        date: today.subtract(const Duration(days: 10)),
      ),
      Transaction(
        title: 'Gas Station',
        description: 'Fuel for car',
        amount: 300000,
        type: TransactionType.expense,
        category: TransactionCategory.transportation,
        date: today.subtract(const Duration(days: 12)),
      ),
      Transaction(
        title: 'Dinner Out',
        description: 'Dinner with family',
        amount: 250000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        date: today.subtract(const Duration(days: 15)),
      ),
      Transaction(
        title: 'Emergency Fund',
        description: 'Monthly savings',
        amount: 1000000,
        type: TransactionType.expense,
        category: TransactionCategory.savings,
        date: today.subtract(const Duration(days: 20)),
      ),
    ];

    for (final transaction in transactions) {
      await HiveService.addTransaction(transaction);
    }
  }
}
