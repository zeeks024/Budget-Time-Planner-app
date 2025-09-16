import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../providers/schedule_provider.dart';
import '../models/schedule.dart';
import '../utils/theme.dart';
import '../widgets/schedule_card.dart';
import '../widgets/add_schedule_dialog.dart';
import 'pomodoro_timer_screen.dart';

enum ScheduleViewMode { daily, weekly }

final scheduleViewModeProvider =
    StateProvider<ScheduleViewMode>((ref) => ScheduleViewMode.daily);

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();

  @override
  bool get wantKeepAlive => true; // Keep state alive when switching tabs

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    final selectedDate = ref.watch(selectedDateProvider);
    final schedulesForSelectedDate =
        ref.watch(schedulesForSelectedDateProvider);
    final allSchedules = ref.watch(scheduleProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 24,
              width: 24,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
            const Text('Schedule'),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          dividerColor: Colors.transparent,
          indicatorSize: TabBarIndicatorSize.tab,
          tabs: const [
            Tab(icon: Icon(Icons.calendar_today), text: 'Calendar'),
            Tab(icon: Icon(Icons.list), text: 'List View'),
            Tab(icon: Icon(Icons.view_week), text: 'Daily/Weekly'),
            Tab(icon: Icon(Icons.assignment), text: 'Tasks'),
            Tab(icon: Icon(Icons.timer), text: 'Pomodoro'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: const BouncingScrollPhysics(), // Better scrolling
        children: [
          // Calendar View
          Column(
            children: [
              Card(
                margin: const EdgeInsets.all(16),
                child: TableCalendar<Schedule>(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  calendarFormat: _calendarFormat,
                  selectedDayPredicate: (day) => isSameDay(selectedDate, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    ref.read(selectedDateProvider.notifier).state = selectedDay;
                    setState(() {
                      _focusedDay = focusedDay;
                    });
                  },
                  onFormatChanged: (format) {
                    setState(() {
                      _calendarFormat = format;
                    });
                  },
                  eventLoader: (day) {
                    return allSchedules
                        .where((schedule) => isSameDay(schedule.startTime, day))
                        .toList();
                  },
                  calendarStyle: CalendarStyle(
                    outsideDaysVisible: false,
                    weekendTextStyle: const TextStyle(color: AppColors.primary),
                    holidayTextStyle: const TextStyle(color: AppColors.primary),
                    selectedDecoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    markerDecoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: true,
                    titleCentered: true,
                    formatButtonShowsNext: false,
                    formatButtonDecoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    formatButtonTextStyle: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Expanded(
                child:
                    _buildScheduleList(schedulesForSelectedDate, selectedDate),
              ),
            ],
          ),

          // Schedules List View with View Mode Toggle
          _buildSchedulesWithViewMode(allSchedules),

          // Daily/Weekly View
          _buildDailyWeeklyView(allSchedules),

          // Assignments Tab - Simple implementation
          _buildAssignmentsTab(),

          // Pomodoro Timer Tab
          const PomodoroTimerScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddScheduleDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSchedulesWithViewMode(List<Schedule> schedules) {
    return Column(
      children: [
        // View mode toggle
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Text('View: ',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              Consumer(
                builder: (context, ref, child) {
                  final viewMode = ref.watch(scheduleViewModeProvider);
                  return SegmentedButton<ScheduleViewMode>(
                    segments: const [
                      ButtonSegment(
                        value: ScheduleViewMode.daily,
                        label: Text('Daily'),
                        icon: Icon(Icons.today),
                      ),
                      ButtonSegment(
                        value: ScheduleViewMode.weekly,
                        label: Text('Weekly'),
                        icon: Icon(Icons.view_week),
                      ),
                    ],
                    selected: {viewMode},
                    onSelectionChanged: (Set<ScheduleViewMode> newSelection) {
                      ref.read(scheduleViewModeProvider.notifier).state =
                          newSelection.first;
                    },
                  );
                },
              ),
            ],
          ),
        ),
        Expanded(child: _buildAllSchedulesList(schedules)),
      ],
    );
  }

  Widget _buildDailyWeeklyView(List<Schedule> schedules) {
    return Consumer(
      builder: (context, ref, child) {
        final viewMode = ref.watch(scheduleViewModeProvider);
        final selectedDate = ref.watch(selectedDateProvider);

        if (viewMode == ScheduleViewMode.daily) {
          return _buildDailyView(schedules, selectedDate);
        } else {
          return _buildWeeklyView(schedules, selectedDate);
        }
      },
    );
  }

  Widget _buildDailyView(List<Schedule> schedules, DateTime selectedDate) {
    final daySchedules = schedules
        .where(
            (schedule) => DateUtils.isSameDay(schedule.startTime, selectedDate))
        .toList();

    return Column(
      children: [
        // Date selector
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  final newDate =
                      selectedDate.subtract(const Duration(days: 1));
                  ref.read(selectedDateProvider.notifier).state = newDate;
                },
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                DateFormat('EEEE, MMMM d').format(selectedDate),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () {
                  final newDate = selectedDate.add(const Duration(days: 1));
                  ref.read(selectedDateProvider.notifier).state = newDate;
                },
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        Expanded(
          child: _buildScheduleList(daySchedules, selectedDate),
        ),
      ],
    );
  }

  Widget _buildWeeklyView(List<Schedule> schedules, DateTime selectedDate) {
    final startOfWeek =
        selectedDate.subtract(Duration(days: selectedDate.weekday - 1));
    final weekDays =
        List.generate(7, (index) => startOfWeek.add(Duration(days: index)));

    return Column(
      children: [
        // Week selector
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  final newDate =
                      selectedDate.subtract(const Duration(days: 7));
                  ref.read(selectedDateProvider.notifier).state = newDate;
                },
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                '${DateFormat('MMM d').format(weekDays.first)} - ${DateFormat('MMM d').format(weekDays.last)}',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () {
                  final newDate = selectedDate.add(const Duration(days: 7));
                  ref.read(selectedDateProvider.notifier).state = newDate;
                },
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: weekDays.length,
            itemBuilder: (context, index) {
              final day = weekDays[index];
              final daySchedules = schedules
                  .where((schedule) =>
                      DateUtils.isSameDay(schedule.startTime, day))
                  .toList();

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  title: Text(
                    DateFormat('EEEE, MMM d').format(day),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${daySchedules.length} schedule(s)'),
                  children: daySchedules
                      .map((schedule) => ListTile(
                            title: Text(schedule.title),
                            subtitle: Text(
                                DateFormat('HH:mm').format(schedule.startTime)),
                            leading: Icon(
                              schedule.isCompleted
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: schedule.isCompleted ? Colors.green : null,
                            ),
                            onTap: () =>
                                _showScheduleDetails(context, schedule),
                          ))
                      .toList(),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAssignmentsTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Simple Task Manager',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Create and manage your daily tasks and assignments here',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // Simple task creation dialog
              _showSimpleTaskDialog(context);
            },
            icon: const Icon(Icons.add),
            label: const Text('Add Task'),
          ),
        ],
      ),
    );
  }

  void _showSimpleTaskDialog(BuildContext context) {
    final titleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Simple Task'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(
            labelText: 'Task Title',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                // Add to schedule provider as a simple task
                final now = DateTime.now();
                final schedule = Schedule(
                  title: titleController.text,
                  description: 'Simple task',
                  startTime: now,
                  endTime: now.add(const Duration(hours: 1)),
                  category: 'Task',
                );
                ref.read(scheduleProvider.notifier).addSchedule(schedule);
                Navigator.of(context).pop();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList(List<Schedule> schedules, DateTime date) {
    if (schedules.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 24),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.event_busy,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No schedules for ${DateFormat('MMM d, y').format(date)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => _showAddScheduleDialog(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Schedule'),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: schedules.length,
      itemBuilder: (context, index) {
        final schedule = schedules[index];
        return ScheduleCard(
          schedule: schedule,
          onTap: () => _showScheduleDetails(context, schedule),
          onToggleComplete: () {
            ref
                .read(scheduleProvider.notifier)
                .toggleScheduleCompletion(schedule.id);
          },
        );
      },
    );
  }

  Widget _buildAllSchedulesList(List<Schedule> schedules) {
    if (schedules.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.schedule,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No schedules yet',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () => _showAddScheduleDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Add First Schedule'),
            ),
          ],
        ),
      );
    }

    // Group schedules by date
    final groupedSchedules = <DateTime, List<Schedule>>{};
    for (final schedule in schedules) {
      final date = DateTime(
        schedule.startTime.year,
        schedule.startTime.month,
        schedule.startTime.day,
      );
      groupedSchedules.putIfAbsent(date, () => []).add(schedule);
    }

    final sortedDates = groupedSchedules.keys.toList()
      ..sort((a, b) => a.compareTo(b));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedDates.length,
      itemBuilder: (context, index) {
        final date = sortedDates[index];
        final daySchedules = groupedSchedules[date]!
          ..sort((a, b) => a.startTime.compareTo(b.startTime));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                DateFormat('EEEE, MMMM d, y').format(date),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
              ),
            ),
            ...daySchedules.map((schedule) => ScheduleCard(
                  schedule: schedule,
                  onTap: () => _showScheduleDetails(context, schedule),
                  onToggleComplete: () {
                    ref
                        .read(scheduleProvider.notifier)
                        .toggleScheduleCompletion(schedule.id);
                  },
                )),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  void _showAddScheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddScheduleDialog(),
    );
  }

  void _showScheduleDetails(BuildContext context, Schedule schedule) {
    showDialog(
      context: context,
      builder: (context) => AddScheduleDialog(schedule: schedule),
    );
  }
}
