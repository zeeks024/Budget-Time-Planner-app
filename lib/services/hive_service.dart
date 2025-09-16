import 'package:hive_flutter/hive_flutter.dart';
import '../models/schedule.dart';
import '../models/transaction.dart';
import '../models/budget.dart';
import '../models/savings_goal.dart';
import '../models/bill_reminder.dart';
import '../models/assignment.dart';
import '../models/exam.dart';

class HiveService {
  static const String schedulesBoxName = 'schedules';
  static const String transactionsBoxName = 'transactions';
  static const String budgetsBoxName = 'budgets';
  static const String savingsGoalsBoxName = 'savings_goals';
  static const String billRemindersBoxName = 'bill_reminders';
  static const String assignmentsBoxName = 'assignments';
  static const String examsBoxName = 'exams';
  static const String settingsBoxName = 'settings';

  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    await Hive.initFlutter();

    // Register adapters with safe registration
    _safeRegisterAdapter(() => Hive.registerAdapter(ScheduleAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(SchedulePriorityAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(TransactionAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(TransactionTypeAdapter()));
    _safeRegisterAdapter(
        () => Hive.registerAdapter(TransactionCategoryAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(BudgetAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(BudgetPeriodAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(SavingsGoalAdapter()));
    _safeRegisterAdapter(
        () => Hive.registerAdapter(SavingsGoalPriorityAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(BillReminderAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(BillCategoryAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(BillFrequencyAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(AssignmentAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(AssignmentTypeAdapter()));
    _safeRegisterAdapter(
        () => Hive.registerAdapter(AssignmentPriorityAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(AssignmentStatusAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(ExamAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(ExamTypeAdapter()));
    _safeRegisterAdapter(() => Hive.registerAdapter(ExamStatusAdapter()));

    // Open boxes
    await Hive.openBox<Schedule>(schedulesBoxName);
    await Hive.openBox<Transaction>(transactionsBoxName);
    await Hive.openBox<Budget>(budgetsBoxName);
    await Hive.openBox<SavingsGoal>(savingsGoalsBoxName);
    await Hive.openBox<BillReminder>(billRemindersBoxName);
    await Hive.openBox<Assignment>(assignmentsBoxName);
    await Hive.openBox<Exam>(examsBoxName);
    await Hive.openBox(settingsBoxName);

    _initialized = true;
  }

  static void _safeRegisterAdapter(Function registerFunction) {
    try {
      registerFunction();
    } catch (e) {
      // Adapter already registered, skip
      print('Adapter already registered: $e');
    }
  }

  static Box<Schedule> get schedulesBox => Hive.box<Schedule>(schedulesBoxName);
  static Box<Transaction> get transactionsBox =>
      Hive.box<Transaction>(transactionsBoxName);
  static Box<Budget> get budgetsBox => Hive.box<Budget>(budgetsBoxName);
  static Box<SavingsGoal> get savingsGoalsBox =>
      Hive.box<SavingsGoal>(savingsGoalsBoxName);
  static Box<BillReminder> get billRemindersBox =>
      Hive.box<BillReminder>(billRemindersBoxName);
  static Box<Assignment> get assignmentsBox =>
      Hive.box<Assignment>(assignmentsBoxName);
  static Box<Exam> get examsBox => Hive.box<Exam>(examsBoxName);
  static Box get settingsBox => Hive.box(settingsBoxName);

  // Schedule operations
  static Future<void> addSchedule(Schedule schedule) async {
    await schedulesBox.put(schedule.id, schedule);
  }

  static Future<void> updateSchedule(Schedule schedule) async {
    await schedulesBox.put(schedule.id, schedule);
  }

  static Future<void> deleteSchedule(String id) async {
    await schedulesBox.delete(id);
  }

  static Schedule? getSchedule(String id) {
    return schedulesBox.get(id);
  }

  static List<Schedule> getAllSchedules() {
    return schedulesBox.values.toList();
  }

  static List<Schedule> getSchedulesForDate(DateTime date) {
    return schedulesBox.values.where((schedule) {
      return isSameDay(schedule.startTime, date);
    }).toList();
  }

  static List<Schedule> getSchedulesForDateRange(DateTime start, DateTime end) {
    return schedulesBox.values.where((schedule) {
      return schedule.startTime
              .isAfter(start.subtract(const Duration(days: 1))) &&
          schedule.startTime.isBefore(end.add(const Duration(days: 1)));
    }).toList();
  }

  // Transaction operations
  static Future<void> addTransaction(Transaction transaction) async {
    await transactionsBox.put(transaction.id, transaction);
  }

  static Future<void> updateTransaction(Transaction transaction) async {
    await transactionsBox.put(transaction.id, transaction);
  }

  static Future<void> deleteTransaction(String id) async {
    await transactionsBox.delete(id);
  }

  static Transaction? getTransaction(String id) {
    return transactionsBox.get(id);
  }

  static List<Transaction> getAllTransactions() {
    return transactionsBox.values.toList();
  }

  static List<Transaction> getTransactionsForDate(DateTime date) {
    return transactionsBox.values.where((transaction) {
      return isSameDay(transaction.date, date);
    }).toList();
  }

  static List<Transaction> getTransactionsForDateRange(
      DateTime start, DateTime end) {
    return transactionsBox.values.where((transaction) {
      return transaction.date
              .isAfter(start.subtract(const Duration(days: 1))) &&
          transaction.date.isBefore(end.add(const Duration(days: 1)));
    }).toList();
  }

  static List<Transaction> getTransactionsByType(TransactionType type) {
    return transactionsBox.values.where((transaction) {
      return transaction.type == type;
    }).toList();
  }

  static List<Transaction> getTransactionsByCategory(
      TransactionCategory category) {
    return transactionsBox.values.where((transaction) {
      return transaction.category == category;
    }).toList();
  }

  // Settings operations
  static Future<void> setSetting(String key, dynamic value) async {
    await settingsBox.put(key, value);
  }

  static T? getSetting<T>(String key, {T? defaultValue}) {
    return settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  static Future<void> deleteSetting(String key) async {
    await settingsBox.delete(key);
  }

  // Budget operations
  static Future<void> addBudget(Budget budget) async {
    await budgetsBox.put(budget.id, budget);
  }

  static Future<void> updateBudget(Budget budget) async {
    await budgetsBox.put(budget.id, budget);
  }

  static Future<void> deleteBudget(String id) async {
    await budgetsBox.delete(id);
  }

  static Budget? getBudget(String id) {
    return budgetsBox.get(id);
  }

  static List<Budget> getAllBudgets() {
    return budgetsBox.values.toList();
  }

  // Savings Goal operations
  static Future<void> addSavingsGoal(SavingsGoal goal) async {
    await savingsGoalsBox.put(goal.id, goal);
  }

  static Future<void> updateSavingsGoal(SavingsGoal goal) async {
    await savingsGoalsBox.put(goal.id, goal);
  }

  static Future<void> deleteSavingsGoal(String id) async {
    await savingsGoalsBox.delete(id);
  }

  static SavingsGoal? getSavingsGoal(String id) {
    return savingsGoalsBox.get(id);
  }

  static List<SavingsGoal> getAllSavingsGoals() {
    return savingsGoalsBox.values.toList();
  }

  // Bill Reminder operations
  static Future<void> addBillReminder(BillReminder bill) async {
    await billRemindersBox.put(bill.id, bill);
  }

  static Future<void> updateBillReminder(BillReminder bill) async {
    await billRemindersBox.put(bill.id, bill);
  }

  static Future<void> deleteBillReminder(String id) async {
    await billRemindersBox.delete(id);
  }

  static BillReminder? getBillReminder(String id) {
    return billRemindersBox.get(id);
  }

  static List<BillReminder> getAllBillReminders() {
    return billRemindersBox.values.toList();
  }

  // Assignment operations
  static Future<void> addAssignment(Assignment assignment) async {
    await assignmentsBox.put(assignment.id, assignment);
  }

  static Future<void> updateAssignment(Assignment assignment) async {
    await assignmentsBox.put(assignment.id, assignment);
  }

  static Future<void> deleteAssignment(String id) async {
    await assignmentsBox.delete(id);
  }

  static Assignment? getAssignment(String id) {
    return assignmentsBox.get(id);
  }

  static List<Assignment> getAllAssignments() {
    return assignmentsBox.values.toList();
  }

  // Exam operations
  static Future<void> addExam(Exam exam) async {
    await examsBox.put(exam.id, exam);
  }

  static Future<void> updateExam(Exam exam) async {
    await examsBox.put(exam.id, exam);
  }

  static Future<void> deleteExam(String id) async {
    await examsBox.delete(id);
  }

  static Exam? getExam(String id) {
    return examsBox.get(id);
  }

  static List<Exam> getAllExams() {
    return examsBox.values.toList();
  }

  // Utility functions
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  static Future<void> clearAllData() async {
    await schedulesBox.clear();
    await transactionsBox.clear();
    await budgetsBox.clear();
    await savingsGoalsBox.clear();
    await billRemindersBox.clear();
    await assignmentsBox.clear();
    await examsBox.clear();
    await settingsBox.clear();
  }

  static Future<void> dispose() async {
    await Hive.close();
  }

  // Statistics helpers
  static double getTotalIncomeForMonth(DateTime month) {
    final transactions = getTransactionsForDateRange(
      DateTime(month.year, month.month, 1),
      DateTime(month.year, month.month + 1, 0),
    );

    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  static double getTotalExpenseForMonth(DateTime month) {
    final transactions = getTransactionsForDateRange(
      DateTime(month.year, month.month, 1),
      DateTime(month.year, month.month + 1, 0),
    );

    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  static double getTotalIncomeForDate(DateTime date) {
    final transactions = getTransactionsForDate(date);

    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  static double getTotalExpenseForDate(DateTime date) {
    final transactions = getTransactionsForDate(date);

    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  static Map<TransactionCategory, double> getExpensesByCategory(
      DateTime month) {
    final transactions = getTransactionsForDateRange(
      DateTime(month.year, month.month, 1),
      DateTime(month.year, month.month + 1, 0),
    ).where((t) => t.type == TransactionType.expense);

    final Map<TransactionCategory, double> result = {};

    for (final transaction in transactions) {
      result[transaction.category] =
          (result[transaction.category] ?? 0) + transaction.amount;
    }

    return result;
  }
}
