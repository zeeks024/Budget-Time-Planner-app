import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/budget_provider.dart';
import '../models/savings_goal.dart';
import '../widgets/add_savings_goal_dialog.dart';
import '../widgets/savings_goal_card.dart';

class SavingsGoalsScreen extends ConsumerWidget {
  const SavingsGoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savingsGoals = ref.watch(savingsGoalsProvider);
    final activeGoals =
        savingsGoals.where((goal) => !goal.isCompleted).toList();
    final completedGoals =
        savingsGoals.where((goal) => goal.isCompleted).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Savings Goals'),
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => _showAddSavingsGoalDialog(context),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Active Goals'),
              Tab(text: 'Completed'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildActiveGoalsTab(context, ref, activeGoals),
            _buildCompletedGoalsTab(context, ref, completedGoals),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveGoalsTab(
      BuildContext context, WidgetRef ref, List<SavingsGoal> activeGoals) {
    if (activeGoals.isEmpty) {
      return _buildEmptyState(
        context,
        'No Active Goals',
        'Set your first savings goal to start building your future',
        Icons.savings_outlined,
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSavingsOverview(activeGoals),
          const SizedBox(height: 24),
          _buildProgressChart(activeGoals),
          const SizedBox(height: 24),
          _buildGoalsList(context, ref, activeGoals, false),
        ],
      ),
    );
  }

  Widget _buildCompletedGoalsTab(
      BuildContext context, WidgetRef ref, List<SavingsGoal> completedGoals) {
    if (completedGoals.isEmpty) {
      return _buildEmptyState(
        context,
        'No Completed Goals',
        'Complete your first savings goal to see it here',
        Icons.emoji_events_outlined,
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Completed Goals (${completedGoals.length})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildGoalsList(context, ref, completedGoals, true),
        ],
      ),
    );
  }

  Widget _buildEmptyState(
      BuildContext context, String title, String subtitle, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[500],
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _showAddSavingsGoalDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Create Goal'),
          ),
        ],
      ),
    );
  }

  Widget _buildSavingsOverview(List<SavingsGoal> goals) {
    final totalTarget = goals.fold(0.0, (sum, goal) => sum + goal.targetAmount);
    final totalCurrent =
        goals.fold(0.0, (sum, goal) => sum + goal.currentAmount);
    final averageProgress = goals.isEmpty
        ? 0.0
        : goals.fold(0.0, (sum, goal) => sum + goal.progressPercentage) /
            goals.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Savings Overview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildOverviewCard(
                    'Total Target',
                    '\$${totalTarget.toStringAsFixed(2)}',
                    Icons.flag,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOverviewCard(
                    'Current Savings',
                    '\$${totalCurrent.toStringAsFixed(2)}',
                    Icons.account_balance_wallet,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildOverviewCard(
                    'Remaining',
                    '\$${(totalTarget - totalCurrent).toStringAsFixed(2)}',
                    Icons.trending_up,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOverviewCard(
                    'Average Progress',
                    '${(averageProgress * 100).toInt()}%',
                    Icons.insights,
                    Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressChart(List<SavingsGoal> goals) {
    if (goals.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Goals Progress',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 1.0,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() < goals.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                goals[value.toInt()].title.length > 8
                                    ? '${goals[value.toInt()].title.substring(0, 8)}...'
                                    : goals[value.toInt()].title,
                                style: const TextStyle(fontSize: 10),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text('${(value * 100).toInt()}%');
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: goals.asMap().entries.map((entry) {
                    final index = entry.key;
                    final goal = entry.value;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: goal.progressPercentage.clamp(0.0, 1.0),
                          color: _getGoalColor(goal.title),
                          width: 20,
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4)),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalsList(BuildContext context, WidgetRef ref,
      List<SavingsGoal> goals, bool isCompleted) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isCompleted)
          const Text(
            'Active Goals',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        const SizedBox(height: 16),
        ...goals.map((goal) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SavingsGoalCard(
                goal: goal,
                onEdit: () => _showEditSavingsGoalDialog(context, goal),
                onDelete: () => ref
                    .read(savingsGoalsProvider.notifier)
                    .deleteSavingsGoal(goal.id),
                onAddAmount: (amount) => ref
                    .read(savingsGoalsProvider.notifier)
                    .addToSavingsGoal(goal.id, amount),
              ),
            )),
      ],
    );
  }

  Color _getGoalColor(String title) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
    ];
    return colors[title.hashCode % colors.length];
  }

  void _showAddSavingsGoalDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddSavingsGoalDialog(),
    );
  }

  void _showEditSavingsGoalDialog(BuildContext context, SavingsGoal goal) {
    showDialog(
      context: context,
      builder: (context) => AddSavingsGoalDialog(goal: goal),
    );
  }
}
