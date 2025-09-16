import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../services/notification_service.dart';

enum PomodoroState { ready, running, paused, shortBreak, longBreak }

class PomodoroProvider extends StateNotifier<PomodoroState> {
  PomodoroProvider() : super(PomodoroState.ready);

  int _workDuration = 25; // minutes
  int _shortBreakDuration = 5; // minutes
  int _longBreakDuration = 15; // minutes
  int _currentMinutes = 25;
  int _currentSeconds = 0;
  int _pomodoroCount = 0;
  Timer? _timer;

  int get workDuration => _workDuration;
  int get shortBreakDuration => _shortBreakDuration;
  int get longBreakDuration => _longBreakDuration;
  int get currentMinutes => _currentMinutes;
  int get currentSeconds => _currentSeconds;
  int get pomodoroCount => _pomodoroCount;
  bool get isRunning => _timer?.isActive ?? false;

  void setWorkDuration(int minutes) {
    _workDuration = minutes;
    if (state == PomodoroState.ready) {
      _currentMinutes = minutes;
      _currentSeconds = 0;
    }
  }

  void setShortBreakDuration(int minutes) {
    _shortBreakDuration = minutes;
  }

  void setLongBreakDuration(int minutes) {
    _longBreakDuration = minutes;
  }

  void start() {
    if (state == PomodoroState.ready) {
      state = PomodoroState.running;
      _startTimer();
    } else if (state == PomodoroState.paused) {
      state = PomodoroState.running;
      _startTimer();
    }
  }

  void pause() {
    if (state == PomodoroState.running) {
      state = PomodoroState.paused;
      _timer?.cancel();
    }
  }

  void reset() {
    _timer?.cancel();
    state = PomodoroState.ready;
    _currentMinutes = _workDuration;
    _currentSeconds = 0;
  }

  void skip() {
    _timer?.cancel();
    _completeCurrentSession();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSeconds > 0) {
        _currentSeconds--;
      } else if (_currentMinutes > 0) {
        _currentMinutes--;
        _currentSeconds = 59;
      } else {
        _completeCurrentSession();
      }
    });
  }

  void _completeCurrentSession() {
    _timer?.cancel();

    if (state == PomodoroState.running) {
      // Work session completed
      _pomodoroCount++;
      NotificationService.showNotification(
        id: 100,
        title: 'Pomodoro Complete!',
        body: 'Great job! Time for a break.',
      );

      if (_pomodoroCount % 4 == 0) {
        // Long break after 4 pomodoros
        state = PomodoroState.longBreak;
        _currentMinutes = _longBreakDuration;
      } else {
        // Short break
        state = PomodoroState.shortBreak;
        _currentMinutes = _shortBreakDuration;
      }
      _currentSeconds = 0;
      _startTimer();
    } else if (state == PomodoroState.shortBreak ||
        state == PomodoroState.longBreak) {
      // Break completed
      NotificationService.showNotification(
        id: 101,
        title: 'Break Over!',
        body: 'Ready to start the next pomodoro?',
      );
      state = PomodoroState.ready;
      _currentMinutes = _workDuration;
      _currentSeconds = 0;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final pomodoroProvider =
    StateNotifierProvider<PomodoroProvider, PomodoroState>((ref) {
  return PomodoroProvider();
});

class PomodoroTimerScreen extends ConsumerStatefulWidget {
  const PomodoroTimerScreen({super.key});

  @override
  ConsumerState<PomodoroTimerScreen> createState() =>
      _PomodoroTimerScreenState();
}

class _PomodoroTimerScreenState extends ConsumerState<PomodoroTimerScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pomodoroState = ref.watch(pomodoroProvider);
    final pomodoroNotifier = ref.read(pomodoroProvider.notifier);

    // Animate when timer is running
    if (pomodoroState == PomodoroState.running) {
      _animationController.repeat(reverse: true);
    } else {
      _animationController.reset();
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _getGradientColors(pomodoroState),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getStateTitle(pomodoroState),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${pomodoroNotifier.pomodoroCount} completed',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Timer Display
              Expanded(
                child: Center(
                  child: AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: pomodoroState == PomodoroState.running
                            ? _animation.value
                            : 1.0,
                        child: Container(
                          width: 280,
                          height: 280,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.1),
                            border: Border.all(color: Colors.white, width: 4),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${pomodoroNotifier.currentMinutes.toString().padLeft(2, '0')}:${pomodoroNotifier.currentSeconds.toString().padLeft(2, '0')}',
                                  style: const TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _getStateSubtitle(pomodoroState),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Control Buttons
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildControlButton(
                      icon: Icons.refresh,
                      label: 'Reset',
                      onPressed: () => pomodoroNotifier.reset(),
                    ),
                    _buildMainControlButton(pomodoroState, pomodoroNotifier),
                    _buildControlButton(
                      icon: Icons.skip_next,
                      label: 'Skip',
                      onPressed: () => pomodoroNotifier.skip(),
                    ),
                  ],
                ),
              ),

              // Settings
              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton.icon(
                  onPressed: () => _showSettings(context, pomodoroNotifier),
                  icon: const Icon(Icons.settings),
                  label: const Text('Timer Settings'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainControlButton(
      PomodoroState state, PomodoroProvider notifier) {
    IconData icon;
    String label;
    VoidCallback onPressed;

    switch (state) {
      case PomodoroState.ready:
        icon = Icons.play_arrow;
        label = 'Start';
        onPressed = () => notifier.start();
        break;
      case PomodoroState.running:
        icon = Icons.pause;
        label = 'Pause';
        onPressed = () => notifier.pause();
        break;
      case PomodoroState.paused:
        icon = Icons.play_arrow;
        label = 'Resume';
        onPressed = () => notifier.start();
        break;
      case PomodoroState.shortBreak:
      case PomodoroState.longBreak:
        icon = Icons.play_arrow;
        label = 'Start Work';
        onPressed = () => notifier.reset();
        break;
    }

    return Container(
      width: 80,
      height: 80,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(40),
          onTap: onPressed,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: Colors.black87),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onPressed,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 24, color: Colors.white),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getGradientColors(PomodoroState state) {
    switch (state) {
      case PomodoroState.ready:
      case PomodoroState.running:
      case PomodoroState.paused:
        return [Colors.red.shade400, Colors.red.shade600];
      case PomodoroState.shortBreak:
        return [Colors.green.shade400, Colors.green.shade600];
      case PomodoroState.longBreak:
        return [Colors.blue.shade400, Colors.blue.shade600];
    }
  }

  String _getStateTitle(PomodoroState state) {
    switch (state) {
      case PomodoroState.ready:
        return 'Ready to Focus';
      case PomodoroState.running:
        return 'Focus Time';
      case PomodoroState.paused:
        return 'Paused';
      case PomodoroState.shortBreak:
        return 'Short Break';
      case PomodoroState.longBreak:
        return 'Long Break';
    }
  }

  String _getStateSubtitle(PomodoroState state) {
    switch (state) {
      case PomodoroState.ready:
        return 'Tap start when ready';
      case PomodoroState.running:
        return 'Stay focused!';
      case PomodoroState.paused:
        return 'Take your time';
      case PomodoroState.shortBreak:
        return 'Take a short break';
      case PomodoroState.longBreak:
        return 'Enjoy your long break';
    }
  }

  void _showSettings(BuildContext context, PomodoroProvider notifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pomodoro Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTimerSetting(
              'Work Duration',
              notifier.workDuration,
              (value) => notifier.setWorkDuration(value),
            ),
            _buildTimerSetting(
              'Short Break',
              notifier.shortBreakDuration,
              (value) => notifier.setShortBreakDuration(value),
            ),
            _buildTimerSetting(
              'Long Break',
              notifier.longBreakDuration,
              (value) => notifier.setLongBreakDuration(value),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerSetting(String title, int value, Function(int) onChanged) {
    return ListTile(
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: value > 1 ? () => onChanged(value - 1) : null,
            icon: const Icon(Icons.remove),
          ),
          Text('$value min'),
          IconButton(
            onPressed: value < 60 ? () => onChanged(value + 1) : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
