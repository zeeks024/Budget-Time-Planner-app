import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/assignment.dart';
import '../models/exam.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';

// Assignment Providers
final assignmentsProvider =
    StateNotifierProvider<AssignmentsNotifier, List<Assignment>>((ref) {
  return AssignmentsNotifier();
});

class AssignmentsNotifier extends StateNotifier<List<Assignment>> {
  AssignmentsNotifier() : super([]) {
    _loadAssignments();
  }

  void _loadAssignments() {
    state = HiveService.getAllAssignments();
  }

  Future<void> addAssignment(Assignment assignment) async {
    await HiveService.addAssignment(assignment);
    state = [...state, assignment];

    // Schedule notification
    await NotificationService.scheduleAssignmentReminder(
      assignmentId: assignment.id,
      title: assignment.title,
      subject: assignment.subject,
      dueDate: assignment.dueDate,
    );
  }

  Future<void> updateAssignment(Assignment assignment) async {
    await HiveService.updateAssignment(assignment);
    state = [
      for (final a in state)
        if (a.id == assignment.id) assignment else a,
    ];
  }

  Future<void> deleteAssignment(String id) async {
    await HiveService.deleteAssignment(id);
    state = state.where((assignment) => assignment.id != id).toList();

    // Cancel notification
    await NotificationService.cancelNotification(3000 + id.hashCode);
  }

  Future<void> updateProgress(String assignmentId, double progress) async {
    final assignment = state.firstWhere((a) => a.id == assignmentId);
    AssignmentStatus newStatus = assignment.status;

    if (progress == 0) {
      newStatus = AssignmentStatus.notStarted;
    } else if (progress < 100) {
      newStatus = AssignmentStatus.inProgress;
    } else {
      newStatus = AssignmentStatus.completed;
    }

    final updatedAssignment = assignment.copyWith(
      progressPercentage: progress,
      status: newStatus,
    );
    await updateAssignment(updatedAssignment);
  }

  Future<void> addSpentTime(String assignmentId, int hours) async {
    final assignment = state.firstWhere((a) => a.id == assignmentId);
    final updatedAssignment = assignment.copyWith(
      spentHours: assignment.spentHours + hours,
    );
    await updateAssignment(updatedAssignment);
  }

  List<Assignment> getAssignmentsBySubject(String subject) {
    return state.where((assignment) => assignment.subject == subject).toList();
  }

  List<Assignment> getAssignmentsByStatus(AssignmentStatus status) {
    return state.where((assignment) => assignment.status == status).toList();
  }

  List<Assignment> getOverdueAssignments() {
    return state.where((assignment) => assignment.isOverdue).toList();
  }

  List<Assignment> getUpcomingAssignments() {
    final now = DateTime.now();
    final nextWeek = now.add(const Duration(days: 7));
    return state
        .where((assignment) =>
            assignment.dueDate.isAfter(now) &&
            assignment.dueDate.isBefore(nextWeek) &&
            assignment.status != AssignmentStatus.completed)
        .toList();
  }

  double getAverageGrade() {
    final gradedAssignments = state.where((a) => a.grade != null).toList();
    if (gradedAssignments.isEmpty) return 0.0;

    final totalGrades = gradedAssignments.fold(0.0, (sum, a) => sum + a.grade!);
    return totalGrades / gradedAssignments.length;
  }
}

// Exam Providers
final examsProvider = StateNotifierProvider<ExamsNotifier, List<Exam>>((ref) {
  return ExamsNotifier();
});

class ExamsNotifier extends StateNotifier<List<Exam>> {
  ExamsNotifier() : super([]) {
    _loadExams();
  }

  void _loadExams() {
    state = HiveService.getAllExams();
  }

  Future<void> addExam(Exam exam) async {
    await HiveService.addExam(exam);
    state = [...state, exam];

    // Schedule notifications
    await NotificationService.scheduleExamReminder(
      examId: exam.id,
      title: exam.title,
      subject: exam.subject,
      examDate: exam.examDate,
    );
  }

  Future<void> updateExam(Exam exam) async {
    await HiveService.updateExam(exam);
    state = [
      for (final e in state)
        if (e.id == exam.id) exam else e,
    ];
  }

  Future<void> deleteExam(String id) async {
    await HiveService.deleteExam(id);
    state = state.where((exam) => exam.id != id).toList();

    // Cancel notifications
    await NotificationService.cancelNotification(4000 + id.hashCode);
    await NotificationService.cancelNotification(4001 + id.hashCode);
  }

  Future<void> addStudyTime(String examId, int hours) async {
    final exam = state.firstWhere((e) => e.id == examId);
    final updatedExam = exam.copyWith(
      studyHoursCompleted: exam.studyHoursCompleted + hours,
    );
    await updateExam(updatedExam);
  }

  Future<void> setGrade(String examId, double grade) async {
    final exam = state.firstWhere((e) => e.id == examId);
    final updatedExam = exam.copyWith(
      grade: grade,
      status: ExamStatus.completed,
    );
    await updateExam(updatedExam);
  }

  List<Exam> getExamsBySubject(String subject) {
    return state.where((exam) => exam.subject == subject).toList();
  }

  List<Exam> getExamsByType(ExamType type) {
    return state.where((exam) => exam.type == type).toList();
  }

  List<Exam> getUpcomingExams() {
    final now = DateTime.now();
    return state
        .where((exam) =>
            exam.examDate.isAfter(now) && exam.status == ExamStatus.scheduled)
        .toList()
      ..sort((a, b) => a.examDate.compareTo(b.examDate));
  }

  List<Exam> getExamsThisWeek() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return state
        .where((exam) =>
            exam.examDate.isAfter(startOfWeek) &&
            exam.examDate.isBefore(endOfWeek))
        .toList();
  }

  double getAverageGrade() {
    final gradedExams = state.where((e) => e.grade != null).toList();
    if (gradedExams.isEmpty) return 0.0;

    final totalGrades = gradedExams.fold(0.0, (sum, e) => sum + e.grade!);
    return totalGrades / gradedExams.length;
  }

  int getTotalStudyHours() {
    return state.fold(0, (sum, exam) => sum + exam.studyHoursCompleted);
  }
}

// Study Timer Provider
final studyTimerProvider =
    StateNotifierProvider<StudyTimerNotifier, StudyTimerState>((ref) {
  return StudyTimerNotifier();
});

class StudyTimerState {
  final bool isRunning;
  final int remainingSeconds;
  final String? currentSubject;
  final int totalSessionMinutes;

  const StudyTimerState({
    this.isRunning = false,
    this.remainingSeconds = 0,
    this.currentSubject,
    this.totalSessionMinutes = 25, // Default Pomodoro
  });

  StudyTimerState copyWith({
    bool? isRunning,
    int? remainingSeconds,
    String? currentSubject,
    int? totalSessionMinutes,
  }) {
    return StudyTimerState(
      isRunning: isRunning ?? this.isRunning,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      currentSubject: currentSubject ?? this.currentSubject,
      totalSessionMinutes: totalSessionMinutes ?? this.totalSessionMinutes,
    );
  }
}

class StudyTimerNotifier extends StateNotifier<StudyTimerState> {
  StudyTimerNotifier() : super(const StudyTimerState());

  void startTimer({required String subject, required int minutes}) {
    state = StudyTimerState(
      isRunning: true,
      remainingSeconds: minutes * 60,
      currentSubject: subject,
      totalSessionMinutes: minutes,
    );

    // Schedule notification for when timer ends
    NotificationService.scheduleStudyTimerNotification(
      minutes: minutes,
      subject: subject,
    );

    // Start countdown (in real app, you'd use a Timer)
    _startCountdown();
  }

  void _startCountdown() {
    // This would be implemented with Timer.periodic in a real app
    // For now, this is just the structure
  }

  void pauseTimer() {
    state = state.copyWith(isRunning: false);
  }

  void resumeTimer() {
    state = state.copyWith(isRunning: true);
  }

  void stopTimer() {
    state = const StudyTimerState();
    NotificationService.cancelNotification(5000);
  }

  void addMinutes(int minutes) {
    state = state.copyWith(
      remainingSeconds: state.remainingSeconds + (minutes * 60),
    );
  }
}
