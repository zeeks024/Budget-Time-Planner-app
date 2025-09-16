import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/schedule.dart';
import '../services/hive_service.dart';

// Schedule notifier
class ScheduleNotifier extends StateNotifier<List<Schedule>> {
  ScheduleNotifier() : super([]) {
    loadSchedules();
  }

  void loadSchedules() {
    state = HiveService.getAllSchedules();
  }

  Future<void> addSchedule(Schedule schedule) async {
    await HiveService.addSchedule(schedule);
    state = [...state, schedule];
  }

  Future<void> updateSchedule(Schedule schedule) async {
    await HiveService.updateSchedule(schedule);
    state = [
      for (final s in state)
        if (s.id == schedule.id) schedule else s,
    ];
  }

  Future<void> deleteSchedule(String id) async {
    await HiveService.deleteSchedule(id);
    state = state.where((s) => s.id != id).toList();
  }

  Future<void> toggleScheduleCompletion(String id) async {
    final schedule = state.firstWhere((s) => s.id == id);
    final updatedSchedule =
        schedule.copyWith(isCompleted: !schedule.isCompleted);
    await updateSchedule(updatedSchedule);
  }

  List<Schedule> getSchedulesForDate(DateTime date) {
    return state.where((schedule) {
      return HiveService.isSameDay(schedule.startTime, date);
    }).toList();
  }

  List<Schedule> getTodaySchedules() {
    return getSchedulesForDate(DateTime.now());
  }

  List<Schedule> getUpcomingSchedules() {
    final now = DateTime.now();
    return state.where((schedule) {
      return schedule.startTime.isAfter(now) && !schedule.isCompleted;
    }).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  List<Schedule> getCompletedSchedulesToday() {
    final today = DateTime.now();
    return state.where((schedule) {
      return HiveService.isSameDay(schedule.startTime, today) &&
          schedule.isCompleted;
    }).toList();
  }

  List<Schedule> getPendingSchedulesToday() {
    final today = DateTime.now();
    return state.where((schedule) {
      return HiveService.isSameDay(schedule.startTime, today) &&
          !schedule.isCompleted;
    }).toList();
  }
}

// Schedule provider
final scheduleProvider =
    StateNotifierProvider<ScheduleNotifier, List<Schedule>>((ref) {
  return ScheduleNotifier();
});

// Selected date provider for calendar
final selectedDateProvider = StateProvider<DateTime>((ref) {
  return DateTime.now();
});

// Schedules for selected date
final schedulesForSelectedDateProvider = Provider<List<Schedule>>((ref) {
  final schedules = ref.watch(scheduleProvider);
  final selectedDate = ref.watch(selectedDateProvider);

  return schedules.where((schedule) {
    return HiveService.isSameDay(schedule.startTime, selectedDate);
  }).toList()
    ..sort((a, b) => a.startTime.compareTo(b.startTime));
});

// Today's schedules
final todaySchedulesProvider = Provider<List<Schedule>>((ref) {
  final schedules = ref.watch(scheduleProvider);
  final today = DateTime.now();

  return schedules.where((schedule) {
    return HiveService.isSameDay(schedule.startTime, today);
  }).toList()
    ..sort((a, b) => a.startTime.compareTo(b.startTime));
});

// Completed schedules today
final completedSchedulesTodayProvider = Provider<List<Schedule>>((ref) {
  final todaySchedules = ref.watch(todaySchedulesProvider);
  return todaySchedules.where((schedule) => schedule.isCompleted).toList();
});

// Pending schedules today
final pendingSchedulesTodayProvider = Provider<List<Schedule>>((ref) {
  final todaySchedules = ref.watch(todaySchedulesProvider);
  return todaySchedules.where((schedule) => !schedule.isCompleted).toList();
});

// Upcoming schedules (next 7 days)
final upcomingSchedulesProvider = Provider<List<Schedule>>((ref) {
  final schedules = ref.watch(scheduleProvider);
  final now = DateTime.now();
  final nextWeek = now.add(const Duration(days: 7));

  return schedules.where((schedule) {
    return schedule.startTime.isAfter(now) &&
        schedule.startTime.isBefore(nextWeek) &&
        !schedule.isCompleted;
  }).toList()
    ..sort((a, b) => a.startTime.compareTo(b.startTime));
});
