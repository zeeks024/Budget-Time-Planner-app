import 'package:flutter/material.dart';
import '../services/notification_service.dart';

class NotificationTestScreen extends StatelessWidget {
  const NotificationTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Test'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                await NotificationService.showNotification(
                  id: 1,
                  title: 'Test Notification',
                  body: 'This is a test notification from the app',
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Notification sent! Check your notification panel.'),
                    ),
                  );
                }
              },
              child: const Text('Test Notification'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await NotificationService.showNotification(
                  id: 2,
                  title: 'Pomodoro Break',
                  body: 'Time for a 5-minute break! 🍅',
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Pomodoro notification sent!'),
                    ),
                  );
                }
              },
              child: const Text('Test Pomodoro Notification'),
            ),
            const SizedBox(height: 40),
            const Text(
              'Instructions:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                '1. Tap the buttons above to test notifications\n'
                '2. Check your device notification panel\n'
                '3. On mobile, swipe down from top to see notifications\n'
                '4. Notifications should appear even when app is minimized',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
