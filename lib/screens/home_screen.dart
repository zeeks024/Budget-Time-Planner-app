import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/schedule_provider.dart';
import '../providers/transaction_provider.dart';
import '../providers/settings_provider.dart';
import '../models/transaction.dart';
import '../models/schedule.dart';
import '../utils/theme.dart';
import '../widgets/summary_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/recent_item_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completedSchedules = ref.watch(completedSchedulesTodayProvider);
    final pendingSchedules = ref.watch(pendingSchedulesTodayProvider);
    final upcomingSchedules = ref.watch(upcomingSchedulesProvider);

    final todayIncome = ref.watch(todayIncomeProvider);
    final todayExpense = ref.watch(todayExpenseProvider);
    final todayBalance = ref.watch(todayBalanceProvider);
    final recentTransactions = ref.watch(recentTransactionsProvider);

    final currencySymbol = ref.watch(currencySymbolProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 32,
              width: 32,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  DateFormat('EEEE, MMMM d, y').format(DateTime.now()),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Add notification functionality
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(scheduleProvider);
          ref.invalidate(transactionProvider);
          // Add small delay for better UX
          await Future.delayed(const Duration(milliseconds: 300));
        },
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(), // Better scrolling experience
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Stats
              Text(
                'Today\'s Overview',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),

              // Budget Summary Cards
              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      title: 'Income',
                      value:
                          '$currencySymbol${NumberFormat('#,###').format(todayIncome)}',
                      icon: Icons.trending_up,
                      color: AppColors.income,
                      subtitle: 'Today',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SummaryCard(
                      title: 'Expense',
                      value:
                          '$currencySymbol${NumberFormat('#,###').format(todayExpense)}',
                      icon: Icons.trending_down,
                      color: AppColors.expense,
                      subtitle: 'Today',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              SummaryCard(
                title: 'Balance',
                value:
                    '$currencySymbol${NumberFormat('#,###').format(todayBalance)}',
                icon: Icons.account_balance_wallet,
                color: todayBalance >= 0 ? AppColors.success : AppColors.error,
                subtitle: 'Today\'s net balance',
                isFullWidth: true,
              ),

              const SizedBox(height: 12),

              // Schedule Summary Cards
              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      title: 'Completed',
                      value: '${completedSchedules.length}',
                      icon: Icons.check_circle,
                      color: AppColors.success,
                      subtitle: 'Tasks done',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SummaryCard(
                      title: 'Pending',
                      value: '${pendingSchedules.length}',
                      icon: Icons.pending,
                      color: AppColors.warning,
                      subtitle: 'Tasks left',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Budget Planning Summary
              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      title: 'Active Budgets',
                      value:
                          '0', // Placeholder - will be dynamic when provider is connected
                      icon: Icons.account_balance_wallet,
                      color: AppColors.primary,
                      subtitle: 'Categories',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SummaryCard(
                      title: 'Savings Goals',
                      value:
                          '0', // Placeholder - will be dynamic when provider is connected
                      icon: Icons.savings,
                      color: Colors.green,
                      subtitle: 'Active goals',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Quick Actions
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  QuickActionButton(
                    icon: Icons.add_task,
                    label: 'Add Task',
                    color: AppColors.primary,
                    onTap: () => _showAddTaskDialog(context, ref),
                  ),
                  QuickActionButton(
                    icon: Icons.account_balance_wallet,
                    label: 'Budget Plan',
                    color: Colors.blue,
                    onTap: () => _navigateToBudgetTab(context),
                  ),
                  QuickActionButton(
                    icon: Icons.savings,
                    label: 'Savings Goal',
                    color: Colors.green,
                    onTap: () => _navigateToSavingsTab(context),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Second row of Quick Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  QuickActionButton(
                    icon: Icons.add_circle,
                    label: 'Add Income',
                    color: AppColors.income,
                    onTap: () => _showAddTransactionDialog(
                        context, ref, TransactionType.income),
                  ),
                  QuickActionButton(
                    icon: Icons.remove_circle,
                    label: 'Add Expense',
                    color: AppColors.expense,
                    onTap: () => _showAddTransactionDialog(
                        context, ref, TransactionType.expense),
                  ),
                  QuickActionButton(
                    icon: Icons.notifications,
                    label: 'Reminders',
                    color: Colors.orange,
                    onTap: () => _showRemindersInfo(context),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Upcoming Schedules
              if (upcomingSchedules.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upcoming Tasks',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to schedule screen
                      },
                      child: const Text('See All'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...upcomingSchedules.take(3).map(
                    (schedule) => RecentItemCard.schedule(schedule: schedule)),
                const SizedBox(height: 24),
              ],

              // Recent Transactions
              if (recentTransactions.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Transactions',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to budget screen
                      },
                      child: const Text('See All'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...recentTransactions
                    .take(5)
                    .map((transaction) => RecentItemCard.transaction(
                          transaction: transaction,
                          currencySymbol: currencySymbol,
                        )),
              ],

              const SizedBox(height: 100), // Bottom padding for navigation bar
            ],
          ),
        ),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Quick Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                final now = DateTime.now();
                final schedule = Schedule(
                  title: titleController.text,
                  description: 'Quick task from dashboard',
                  startTime: now,
                  endTime: now.add(const Duration(hours: 1)),
                  category: 'Quick Task',
                );
                ref.read(scheduleProvider.notifier).addSchedule(schedule);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Task added successfully!')),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _navigateToBudgetTab(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text('Go to Budget tab → Budget Planning to manage your budgets'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _navigateToSavingsTab(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Go to Budget tab → Savings Goals to manage your goals'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showAddTransactionDialog(
      BuildContext context, WidgetRef ref, TransactionType type) {
    final amountController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
            'Add ${type == TransactionType.income ? 'Income' : 'Expense'}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amountController,
              decoration: InputDecoration(
                labelText: 'Amount',
                border: const OutlineInputBorder(),
                prefixText: ref.read(currencySymbolProvider),
              ),
              keyboardType: TextInputType.number,
              autofocus: true,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text);
              if (amount != null &&
                  amount > 0 &&
                  descriptionController.text.isNotEmpty) {
                final transaction = Transaction(
                  title: descriptionController.text,
                  description:
                      'Quick ${type == TransactionType.income ? 'income' : 'expense'} from dashboard',
                  amount: amount,
                  category: type == TransactionType.income
                      ? TransactionCategory.other
                      : TransactionCategory.other,
                  type: type,
                  date: DateTime.now(),
                );
                ref
                    .read(transactionProvider.notifier)
                    .addTransaction(transaction);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          '${type == TransactionType.income ? 'Income' : 'Expense'} added successfully!')),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showRemindersInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bill Reminders'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.notifications_active, size: 64, color: Colors.orange),
            SizedBox(height: 16),
            Text(
              'Bill reminders and notifications are active in the background.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Go to Budget tab to set up bill reminders and savings goal notifications.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
