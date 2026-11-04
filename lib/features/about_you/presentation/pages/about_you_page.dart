import 'package:flutter/material.dart';

import '../../../../core/content/app_content.dart';
import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_entry.dart';
import '../../../../core/widgets/journey_progress.dart';
import '../../../../core/widgets/romantic_button.dart';
import '../../../timeline/presentation/pages/timeline_page.dart';

class AboutYouPage extends StatelessWidget {
  const AboutYouPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const JourneyProgress(
              currentStep: 2,
              totalSteps: 8,
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  28,
                  24,
                  20,
                ),
                children: [
                  Text(
                    'في حاجات بحبها فيكِ... ❤️',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'ومش كلها حاجات ممكن تتشرح بسهولة.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 28),

                  ...List.generate(
                    AppContent.thingsILove.length,
                    (index) {
                      final item =
                          AppContent.thingsILove[index];

                      return Padding(
                        padding:
                            const EdgeInsets.only(bottom: 14),
                        child: AnimatedEntry(
                          index: index,
                          stagger: const Duration(
                            milliseconds: 100,
                          ),
                          child: _AboutYouCard(
                            item: item,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primary.withValues(
                            alpha: 0.14,
                          ),
                          AppTheme.gold.withValues(
                            alpha: 0.08,
                          ),
                        ],
                      ),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: Text(
                      'والحقيقة؟ دي مجرد شوية حاجات من حاجات كتير جدًا. 🤗',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: RomanticButton(
                label: 'طب فاكرة اللي حصل؟ 🕰️',
                icon: Icons.history_rounded,
                onPressed: () {
                  Navigator.of(context).push(
                    heartPageRoute(
                      const TimelinePage(),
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

class _AboutYouCard extends StatelessWidget {
  const _AboutYouCard({
    required this.item,
  });

  final AboutYouItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.primary.withValues(
            alpha: 0.18,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.emoji,
            style: const TextStyle(fontSize: 28),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppTheme.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  item.description,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    height: 1.65,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}