import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/budget.dart';
import '../models/savings_goal.dart';
import '../models/bill_reminder.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';

// Budget Providers
final budgetsProvider =
    StateNotifierProvider<BudgetsNotifier, List<Budget>>((ref) {
  return BudgetsNotifier();
});

class BudgetsNotifier extends StateNotifier<List<Budget>> {
  BudgetsNotifier() : super([]) {
    _loadBudgets();
  }

  void _loadBudgets() {
    state = HiveService.getAllBudgets();
  }

  Future<void> addBudget(Budget budget) async {
    await HiveService.addBudget(budget);
    state = [...state, budget];
  }

  Future<void> updateBudget(Budget budget) async {
    await HiveService.updateBudget(budget);
    state = [
      for (final b in state)
        if (b.id == budget.id) budget else b,
    ];

    // Check if budget alert should be triggered
    if (budget.shouldAlert && budget.alertEnabled) {
      await NotificationService.scheduleBudgetAlert(
        categoryName: budget.categoryName,
        spentPercentage: budget.spentPercentage,
        remainingAmount: budget.remainingAmount,
      );
    }
  }

  Future<void> deleteBudget(String id) async {
    await HiveService.deleteBudget(id);
    state = state.where((budget) => budget.id != id).toList();
  }

  Budget? getBudgetByCategory(String categoryId) {
    try {
      return state.firstWhere((budget) => budget.categoryId == categoryId);
    } catch (e) {
      return null;
    }
  }

  List<Budget> getBudgetsByPeriod(BudgetPeriod period) {
    return state.where((budget) => budget.period == period).toList();
  }

  double getTotalAllocated() {
    return state.fold(0.0, (sum, budget) => sum + budget.allocatedAmount);
  }

  double getTotalSpent() {
    return state.fold(0.0, (sum, budget) => sum + budget.spentAmount);
  }

  List<Budget> getOverBudgets() {
    return state.where((budget) => budget.isOverBudget).toList();
  }
}

// Savings Goals Providers
final savingsGoalsProvider =
    StateNotifierProvider<SavingsGoalsNotifier, List<SavingsGoal>>((ref) {
  return SavingsGoalsNotifier();
});

class SavingsGoalsNotifier extends StateNotifier<List<SavingsGoal>> {
  SavingsGoalsNotifier() : super([]) {
    _loadSavingsGoals();
  }

  void _loadSavingsGoals() {
    state = HiveService.getAllSavingsGoals();
  }

  Future<void> addSavingsGoal(SavingsGoal goal) async {
    await HiveService.addSavingsGoal(goal);
    state = [...state, goal];
  }

  Future<void> updateSavingsGoal(SavingsGoal goal) async {
    await HiveService.updateSavingsGoal(goal);
    state = [
      for (final g in state)
        if (g.id == goal.id) goal else g,
    ];
  }

  Future<void> deleteSavingsGoal(String id) async {
    await HiveService.deleteSavingsGoal(id);
    state = state.where((goal) => goal.id != id).toList();
  }

  Future<void> addToSavingsGoal(String goalId, double amount) async {
    final goal = state.firstWhere((g) => g.id == goalId);
    final updatedGoal = goal.copyWith(
      currentAmount: goal.currentAmount + amount,
      isCompleted: (goal.currentAmount + amount) >= goal.targetAmount,
    );
    await updateSavingsGoal(updatedGoal);
  }

  List<SavingsGoal> getActiveSavingsGoals() {
    return state.where((goal) => !goal.isCompleted).toList();
  }

  List<SavingsGoal> getCompletedSavingsGoals() {
    return state.where((goal) => goal.isCompleted).toList();
  }

  double getTotalSavingsTarget() {
    return state.fold(0.0, (sum, goal) => sum + goal.targetAmount);
  }

  double getTotalCurrentSavings() {
    return state.fold(0.0, (sum, goal) => sum + goal.currentAmount);
  }
}

// Bill Reminders Providers
final billRemindersProvider =
    StateNotifierProvider<BillRemindersNotifier, List<BillReminder>>((ref) {
  return BillRemindersNotifier();
});

class BillRemindersNotifier extends StateNotifier<List<BillReminder>> {
  BillRemindersNotifier() : super([]) {
    _loadBillReminders();
  }

  void _loadBillReminders() {
    state = HiveService.getAllBillReminders();
  }

  Future<void> addBillReminder(BillReminder bill) async {
    await HiveService.addBillReminder(bill);
    state = [...state, bill];

    // Schedule notification
    if (bill.notificationEnabled) {
      await NotificationService.scheduleBillReminder(
        billId: bill.id.hashCode,
        billTitle: bill.title,
        amount: bill.amount,
        dueDate: bill.dueDate,
        daysBefore: bill.reminderDaysBefore,
      );
    }
  }

  Future<void> updateBillReminder(BillReminder bill) async {
    await HiveService.updateBillReminder(bill);
    state = [
      for (final b in state)
        if (b.id == bill.id) bill else b,
    ];
  }

  Future<void> deleteBillReminder(String id) async {
    await HiveService.deleteBillReminder(id);
    state = state.where((bill) => bill.id != id).toList();

    // Cancel notification
    await NotificationService.cancelNotification(2000 + id.hashCode);
  }

  Future<void> markBillAsPaid(String billId) async {
    final bill = state.firstWhere((b) => b.id == billId);
    final updatedBill = bill.copyWith(
      isPaid: true,
      paidDate: DateTime.now(),
    );
    await updateBillReminder(updatedBill);
  }

  List<BillReminder> getUnpaidBills() {
    return state.where((bill) => !bill.isPaid).toList();
  }

  List<BillReminder> getOverdueBills() {
    return state.where((bill) => bill.isOverdue).toList();
  }

  List<BillReminder> getUpcomingBills() {
    return state.where((bill) => bill.shouldRemind).toList();
  }

  double getTotalUnpaidAmount() {
    return getUnpaidBills().fold(0.0, (sum, bill) => sum + bill.amount);
  }
}
