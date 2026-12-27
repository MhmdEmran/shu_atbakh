import 'dart:async';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';

/// Active visual cooking timer model.
class ActiveCookingTimer {
  ActiveCookingTimer({
    required this.id,
    required this.recipeId,
    required this.recipeTitleAr,
    required this.stepLabelAr,
    required this.totalSeconds,
    required this.remainingSeconds,
    this.isPaused = false,
  });

  final String id;
  final String recipeId;
  final String recipeTitleAr;
  final String stepLabelAr;
  final int totalSeconds;
  int remainingSeconds;
  bool isPaused;

  double get progress =>
      totalSeconds <= 0 ? 1.0 : (1.0 - (remainingSeconds / totalSeconds)).clamp(0.0, 1.0);

  String get formattedRemaining {
    final mins = remainingSeconds ~/ 60;
    final secs = remainingSeconds % 60;
    final mStr = mins.toString().padLeft(2, '0');
    final sStr = secs.toString().padLeft(2, '0');
    return '$mStr:$sStr';
  }
}

/// Visual-only cooking timer manager (zero audio; periodic timer runs only when active).
class CookingTimerService extends GetxService {
  final RxList<ActiveCookingTimer> timers = <ActiveCookingTimer>[].obs;
  Timer? _ticker;

  void startTimer({
    required String recipeId,
    required String recipeTitleAr,
    required String stepLabelAr,
    required int minutes,
  }) {
    final id = '${recipeId}_$stepLabelAr';
    final existingIndex = timers.indexWhere((t) => t.id == id);
    if (existingIndex != -1) {
      timers[existingIndex].isPaused = false;
      timers.refresh();
      _ensureTickerRunning();
      return;
    }

    final totalSeconds = minutes * 60;
    timers.add(
      ActiveCookingTimer(
        id: id,
        recipeId: recipeId,
        recipeTitleAr: recipeTitleAr,
        stepLabelAr: stepLabelAr,
        totalSeconds: totalSeconds,
        remainingSeconds: totalSeconds,
      ),
    );
    _ensureTickerRunning();
  }

  void togglePause(String timerId) {
    final index = timers.indexWhere((t) => t.id == timerId);
    if (index == -1) return;
    timers[index].isPaused = !timers[index].isPaused;
    timers.refresh();
    _syncTickerState();
  }

  void cancelTimer(String timerId) {
    timers.removeWhere((t) => t.id == timerId);
    _syncTickerState();
  }

  void _ensureTickerRunning() {
    if (_ticker != null && _ticker!.isActive) return;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  void _syncTickerState() {
    final hasRunning = timers.any((t) => !t.isPaused && t.remainingSeconds > 0);
    if (!hasRunning) {
      _ticker?.cancel();
      _ticker = null;
    } else {
      _ensureTickerRunning();
    }
  }

  void _onTick() {
    if (timers.isEmpty) {
      _ticker?.cancel();
      _ticker = null;
      return;
    }

    final completed = <ActiveCookingTimer>[];
    var changed = false;

    for (final timer in timers) {
      if (timer.isPaused) continue;
      if (timer.remainingSeconds > 0) {
        timer.remainingSeconds--;
        changed = true;
      }
      if (timer.remainingSeconds <= 0) {
        completed.add(timer);
      }
    }

    if (completed.isNotEmpty) {
      for (final done in completed) {
        timers.remove(done);
        _showVisualCompletionAlert(done);
      }
    } else if (changed) {
      timers.refresh();
    }

    _syncTickerState();
  }

  void _showVisualCompletionAlert(ActiveCookingTimer timer) {
    if (Get.context == null) return;
    Get.snackbar(
      'انتهى وقت ${timer.stepLabelAr}',
      '${timer.recipeTitleAr} — حان وقت متابعة الخطوة التالية',
      backgroundColor: AppTheme.primaryDark,
      colorText: Colors.white,
      icon: const Icon(Icons.timer_outlined, color: Colors.white),
      duration: const Duration(seconds: 5),
      margin: const EdgeInsets.all(12),
    );
  }

  @override
  void onClose() {
    _ticker?.cancel();
    _ticker = null;
    super.onClose();
  }
}
