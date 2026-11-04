import 'package:flutter/material.dart';
import 'package:fofy/core/theme/app_theme.dart';


class JourneyProgress extends StatelessWidget {
  const JourneyProgress({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final progress = (currentStep / totalSteps).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                backgroundColor: AppTheme.surface,
                valueColor: const AlwaysStoppedAnimation(
                  AppTheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$currentStep/$totalSteps',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}