import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    // Initialize timezone
    tz.initializeTimeZones();

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    _initialized = true;
  }

  static void _onNotificationTap(NotificationResponse response) {
    // Handle notification tap
    print('Notification tapped: ${response.payload}');
  }

  // Request permissions
  static Future<bool> requestPermissions() async {
    final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      return await androidPlugin.requestNotificationsPermission() ?? false;
    }
    return true;
  }

  // Show immediate notification
  static Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'general',
      'General Notifications',
      channelDescription: 'General app notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(id, title, body, details, payload: payload);
  }

  // Schedule notification
  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'scheduled',
      'Scheduled Notifications',
      channelDescription: 'Scheduled notifications for reminders',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      details,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  // Schedule budget alert
  static Future<void> scheduleBudgetAlert({
    required String categoryName,
    required double spentPercentage,
    required double remainingAmount,
  }) async {
    const id = 1000; // Budget alerts start from 1000
    final title = 'Budget Alert: $categoryName';
    final body = spentPercentage >= 1.0
        ? 'You have exceeded your budget for $categoryName!'
        : 'You have used ${(spentPercentage * 100).toInt()}% of your $categoryName budget. \$${remainingAmount.toStringAsFixed(2)} remaining.';

    await showNotification(
      id: id,
      title: title,
      body: body,
      payload: 'budget_alert',
    );
  }

  // Schedule bill reminder
  static Future<void> scheduleBillReminder({
    required int billId,
    required String billTitle,
    required double amount,
    required DateTime dueDate,
    required int daysBefore,
  }) async {
    final reminderDate = dueDate.subtract(Duration(days: daysBefore));

    if (reminderDate.isAfter(DateTime.now())) {
      await scheduleNotification(
        id: 2000 + billId.hashCode, // Bill reminders start from 2000
        title: 'Bill Reminder: $billTitle',
        body:
            'Your bill of \$${amount.toStringAsFixed(2)} is due in $daysBefore days',
        scheduledDate: reminderDate,
        payload: 'bill_reminder_$billId',
      );
    }
  }

  // Schedule assignment reminder
  static Future<void> scheduleAssignmentReminder({
    required String assignmentId,
    required String title,
    required String subject,
    required DateTime dueDate,
  }) async {
    final reminderDate = dueDate.subtract(const Duration(days: 1));

    if (reminderDate.isAfter(DateTime.now())) {
      await scheduleNotification(
        id: 3000 +
            assignmentId.hashCode, // Assignment reminders start from 3000
        title: 'Assignment Due Tomorrow',
        body: '$title ($subject) is due tomorrow',
        scheduledDate: reminderDate,
        payload: 'assignment_reminder_$assignmentId',
      );
    }
  }

  // Schedule exam reminder
  static Future<void> scheduleExamReminder({
    required String examId,
    required String title,
    required String subject,
    required DateTime examDate,
  }) async {
    // Schedule 3 days before
    final reminder3Days = examDate.subtract(const Duration(days: 3));
    if (reminder3Days.isAfter(DateTime.now())) {
      await scheduleNotification(
        id: 4000 + examId.hashCode,
        title: 'Exam in 3 Days',
        body: '$title ($subject) is in 3 days',
        scheduledDate: reminder3Days,
        payload: 'exam_reminder_$examId',
      );
    }

    // Schedule 1 day before
    final reminder1Day = examDate.subtract(const Duration(days: 1));
    if (reminder1Day.isAfter(DateTime.now())) {
      await scheduleNotification(
        id: 4001 + examId.hashCode,
        title: 'Exam Tomorrow',
        body: '$title ($subject) is tomorrow',
        scheduledDate: reminder1Day,
        payload: 'exam_reminder_$examId',
      );
    }
  }

  // Schedule study timer notification
  static Future<void> scheduleStudyTimerNotification({
    required int minutes,
    required String subject,
  }) async {
    final endTime = DateTime.now().add(Duration(minutes: minutes));

    await scheduleNotification(
      id: 5000, // Study timer notifications
      title: 'Study Session Complete',
      body: 'Your $minutes-minute study session for $subject is finished!',
      scheduledDate: endTime,
      payload: 'study_timer_complete',
    );
  }

  // Cancel notification
  static Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  // Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  // Get pending notifications
  static Future<List<PendingNotificationRequest>>
      getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }
}
