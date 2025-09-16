import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction.dart';
import '../services/hive_service.dart';

// Transaction notifier
class TransactionNotifier extends StateNotifier<List<Transaction>> {
  TransactionNotifier() : super([]) {
    loadTransactions();
  }

  void loadTransactions() {
    state = HiveService.getAllTransactions();
  }

  Future<void> addTransaction(Transaction transaction) async {
    await HiveService.addTransaction(transaction);
    state = [...state, transaction];
  }

  Future<void> updateTransaction(Transaction transaction) async {
    await HiveService.updateTransaction(transaction);
    state = [
      for (final t in state)
        if (t.id == transaction.id) transaction else t,
    ];
  }

  Future<void> deleteTransaction(String id) async {
    await HiveService.deleteTransaction(id);
    state = state.where((t) => t.id != id).toList();
  }

  List<Transaction> getTransactionsForDate(DateTime date) {
    return state.where((transaction) {
      return HiveService.isSameDay(transaction.date, date);
    }).toList();
  }

  List<Transaction> getTodayTransactions() {
    return getTransactionsForDate(DateTime.now());
  }

  List<Transaction> getTransactionsForMonth(DateTime month) {
    return state.where((transaction) {
      return transaction.date.year == month.year &&
          transaction.date.month == month.month;
    }).toList();
  }

  double getTotalIncomeForDate(DateTime date) {
    return getTransactionsForDate(date)
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getTotalExpenseForDate(DateTime date) {
    return getTransactionsForDate(date)
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getBalanceForDate(DateTime date) {
    return getTotalIncomeForDate(date) - getTotalExpenseForDate(date);
  }

  double getTotalIncomeForMonth(DateTime month) {
    return getTransactionsForMonth(month)
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getTotalExpenseForMonth(DateTime month) {
    return getTransactionsForMonth(month)
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getBalanceForMonth(DateTime month) {
    return getTotalIncomeForMonth(month) - getTotalExpenseForMonth(month);
  }

  Map<TransactionCategory, double> getExpensesByCategory(DateTime month) {
    final transactions = getTransactionsForMonth(month)
        .where((t) => t.type == TransactionType.expense);

    final Map<TransactionCategory, double> result = {};

    for (final transaction in transactions) {
      result[transaction.category] =
          (result[transaction.category] ?? 0) + transaction.amount;
    }

    return result;
  }

  Map<TransactionCategory, double> getIncomeByCategory(DateTime month) {
    final transactions = getTransactionsForMonth(month)
        .where((t) => t.type == TransactionType.income);

    final Map<TransactionCategory, double> result = {};

    for (final transaction in transactions) {
      result[transaction.category] =
          (result[transaction.category] ?? 0) + transaction.amount;
    }

    return result;
  }
}

// Transaction provider
final transactionProvider =
    StateNotifierProvider<TransactionNotifier, List<Transaction>>((ref) {
  return TransactionNotifier();
});

// Selected month provider for financial overview
final selectedMonthProvider = StateProvider<DateTime>((ref) {
  return DateTime.now();
});

// Today's transactions
final todayTransactionsProvider = Provider<List<Transaction>>((ref) {
  final transactions = ref.watch(transactionProvider);
  final today = DateTime.now();

  return transactions.where((transaction) {
    return HiveService.isSameDay(transaction.date, today);
  }).toList()
    ..sort((a, b) => b.date.compareTo(a.date));
});

// This month's transactions
final thisMonthTransactionsProvider = Provider<List<Transaction>>((ref) {
  final transactions = ref.watch(transactionProvider);
  final selectedMonth = ref.watch(selectedMonthProvider);

  return transactions.where((transaction) {
    return transaction.date.year == selectedMonth.year &&
        transaction.date.month == selectedMonth.month;
  }).toList()
    ..sort((a, b) => b.date.compareTo(a.date));
});

// Today's income
final todayIncomeProvider = Provider<double>((ref) {
  final todayTransactions = ref.watch(todayTransactionsProvider);
  return todayTransactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);
});

// Today's expenses
final todayExpenseProvider = Provider<double>((ref) {
  final todayTransactions = ref.watch(todayTransactionsProvider);
  return todayTransactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);
});

// Today's balance
final todayBalanceProvider = Provider<double>((ref) {
  final income = ref.watch(todayIncomeProvider);
  final expense = ref.watch(todayExpenseProvider);
  return income - expense;
});

// This month's income
final thisMonthIncomeProvider = Provider<double>((ref) {
  final monthTransactions = ref.watch(thisMonthTransactionsProvider);
  return monthTransactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);
});

// This month's expenses
final thisMonthExpenseProvider = Provider<double>((ref) {
  final monthTransactions = ref.watch(thisMonthTransactionsProvider);
  return monthTransactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);
});

// This month's balance
final thisMonthBalanceProvider = Provider<double>((ref) {
  final income = ref.watch(thisMonthIncomeProvider);
  final expense = ref.watch(thisMonthExpenseProvider);
  return income - expense;
});

// Expenses by category for current month
final expensesByCategoryProvider =
    Provider<Map<TransactionCategory, double>>((ref) {
  final monthTransactions = ref.watch(thisMonthTransactionsProvider);
  final expenses =
      monthTransactions.where((t) => t.type == TransactionType.expense);

  final Map<TransactionCategory, double> result = {};

  for (final transaction in expenses) {
    result[transaction.category] =
        (result[transaction.category] ?? 0) + transaction.amount;
  }

  return result;
});

// Income by category for current month
final incomeByCategoryProvider =
    Provider<Map<TransactionCategory, double>>((ref) {
  final monthTransactions = ref.watch(thisMonthTransactionsProvider);
  final income =
      monthTransactions.where((t) => t.type == TransactionType.income);

  final Map<TransactionCategory, double> result = {};

  for (final transaction in income) {
    result[transaction.category] =
        (result[transaction.category] ?? 0) + transaction.amount;
  }

  return result;
});

// Recent transactions (last 10)
final recentTransactionsProvider = Provider<List<Transaction>>((ref) {
  final transactions = ref.watch(transactionProvider);
  return transactions.toList()
    ..sort((a, b) => b.date.compareTo(a.date))
    ..take(10);
});
