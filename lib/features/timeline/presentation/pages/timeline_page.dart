import 'package:flutter/material.dart';

import '../../../../core/content/app_content.dart';
import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_entry.dart';
import '../../../../core/widgets/journey_progress.dart';
import '../../../../core/widgets/romantic_button.dart';
import '../../../memories/presentation/pages/memories_page.dart';

class TimelinePage extends StatelessWidget {
  const TimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const JourneyProgress(
              currentStep: 3,
              totalSteps: 8,
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(
                24,
                26,
                24,
                10,
              ),
              child: Column(
                children: [
                  Text(
                    'الحكاية مش مجرد كلام 🕰️',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'دي شوية لحظات خلت الحكاية تبقى حكايتنا.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  16,
                  24,
                  24,
                ),
                itemCount: AppContent.timeline.length,
                itemBuilder: (context, index) {
                  final item =
                      AppContent.timeline[index];

                  final isLast =
                      index ==
                          AppContent.timeline.length - 1;

                  return AnimatedEntry(
                    index: index,
                    stagger: const Duration(
                      milliseconds: 120,
                    ),
                    child: _TimelineTile(
                      item: item,
                      isLast: isLast,
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: RomanticButton(
                label: 'طب نشوف الذكريات؟ 📸',
                icon: Icons.photo_library_rounded,
                onPressed: () {
                  Navigator.of(context).push(
                    heartPageRoute(
                      const MemoriesPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({
    required this.item,
    required this.isLast,
  });

  final TimelineItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 52,
            child: Column(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(
                      alpha: 0.14,
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.primary.withValues(
                        alpha: 0.35,
                      ),
                    ),
                  ),
                  child: Text(
                    item.emoji,
                    style: const TextStyle(
                      fontSize: 19,
                    ),
                  ),
                ),

                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin:
                          const EdgeInsets.symmetric(
                        vertical: 6,
                      ),
                      color:
                          AppTheme.primary.withValues(
                        alpha: 0.25,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Container(
              margin: const EdgeInsets.only(
                bottom: 20,
              ),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius:
                    BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    item.date,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppTheme.gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    item.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    item.description,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}