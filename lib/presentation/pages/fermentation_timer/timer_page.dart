import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import '../../../presentation/theme/app_colors.dart';
import '../../../presentation/theme/app_spacing.dart';
import '../../../presentation/theme/app_text_styles.dart';

class TimerPage extends ConsumerStatefulWidget {
  const TimerPage({Key? key}) : super(key: key);

  @override
  ConsumerState<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends ConsumerState<TimerPage> {
  late Timer _timer;
  int _secondsRemaining = 0;
  bool _isRunning = false;
  String _currentTimerName = '';

  @override
  void dispose() {
    if (_isRunning) {
      _timer.cancel();
    }
    super.dispose();
  }

  void _startTimer(int seconds, String name) {
    setState(() {
      _secondsRemaining = seconds;
      _isRunning = true;
      _currentTimerName = name;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _timer.cancel();
          _isRunning = false;
          _showTimerCompleteDialog();
        }
      });
    });
  }

  void _pauseTimer() {
    _timer.cancel();
    setState(() => _isRunning = false);
  }

  void _resumeTimer() {
    if (_secondsRemaining > 0) {
      setState(() => _isRunning = true);
      _startTimer(_secondsRemaining, _currentTimerName);
    }
  }

  void _stopTimer() {
    _timer.cancel();
    setState(() {
      _secondsRemaining = 0;
      _isRunning = false;
      _currentTimerName = '';
    });
  }

  void _showTimerCompleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Timer Selesai!'),
        content: Text('$_currentTimerName telah selesai.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Timer Fermentasi', style: AppTextStyles.heading3),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPaddingHorizontal,
            vertical: AppSpacing.screenPaddingVertical,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_isRunning) ...[
                // Active Timer
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withOpacity(0.1),
                        AppColors.secondary.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _currentTimerName,
                        style: AppTextStyles.heading3,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            _formatTime(_secondsRemaining),
                            style: AppTextStyles.heading1.copyWith(
                              color: Colors.white,
                              fontSize: 56,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: _pauseTimer,
                            style: ElevatedButton.styleFrom(
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(AppSpacing.lg),
                            ),
                            child: const Icon(Icons.pause, size: 30),
                          ),
                          const SizedBox(width: AppSpacing.xl),
                          ElevatedButton(
                            onPressed: _stopTimer,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(AppSpacing.lg),
                            ),
                            child: const Icon(Icons.stop, size: 30, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ] else if (!_isRunning && _secondsRemaining > 0) ...[
                // Paused Timer
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _currentTimerName,
                        style: AppTextStyles.heading3,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        _formatTime(_secondsRemaining),
                        style: AppTextStyles.heading2,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      ElevatedButton(
                        onPressed: _resumeTimer,
                        child: Text('Lanjutkan', style: AppTextStyles.buttonText),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],

              // Preset Timers
              Text(
                'Timer Preset',
                style: AppTextStyles.subtitle1,
              ),
              const SizedBox(height: AppSpacing.lg),
              _buildPresetTimer(
                'Bulk Fermentation',
                'Fermentasi awal dengan S&F setiap 30 menit',
                4 * 3600,
              ),
              const SizedBox(height: AppSpacing.md),
              _buildPresetTimer(
                'Cold Proof',
                'Fermentasi dingin untuk develop flavor',
                12 * 3600,
              ),
              const SizedBox(height: AppSpacing.md),
              _buildPresetTimer(
                'Final Proof',
                'Fermentasi akhir sebelum baking',
                3600,
              ),
              const SizedBox(height: AppSpacing.xxl),

              // Custom Timer
              Text(
                'Custom Timer',
                style: AppTextStyles.subtitle1,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Jam',
                style: AppTextStyles.labelMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '0',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '0',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '0',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Start custom timer
                  },
                  child: Text('Mulai Timer', style: AppTextStyles.buttonText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPresetTimer(String name, String description, int seconds) {
    return GestureDetector(
      onTap: () => _startTimer(seconds, name),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: AppSpacing.elevationSm,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.schedule,
              size: 32,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.labelMedium,
                  ),
                  Text(
                    description,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Text(
                _formatTime(seconds),
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
