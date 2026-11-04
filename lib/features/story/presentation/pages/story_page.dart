import 'package:flutter/material.dart';

import '../../../../core/content/app_content.dart';
import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_entry.dart';
import '../../../../core/widgets/journey_progress.dart';
import '../../../../core/widgets/romantic_button.dart';
import '../../../about_you/presentation/pages/about_you_page.dart';

class StoryPage extends StatelessWidget {
  const StoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const JourneyProgress(
              currentStep: 1,
              totalSteps: 8,
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(
                24,
                24,
                24,
                8,
              ),
              child: Column(
                children: [
                  Text(
                    'قصتنا ${AppContent.herName} ❤️',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'مش هحكيلك قصة مثالية... هحكيلك قصتنا إحنا.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(24),
                itemCount: AppContent.story.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: 20),
                itemBuilder: (context, index) {
                  final chapter = AppContent.story[index];

                  return AnimatedEntry(
                    index: index,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppTheme.primary.withValues(
                            alpha: 0.22,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppTheme.primary.withValues(
                                    alpha: 0.12,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  chapter.emoji,
                                  style: const TextStyle(
                                    fontSize: 20,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Text(
                                  chapter.title,
                                  style: textTheme.titleMedium
                                      ?.copyWith(
                                    color: AppTheme.gold,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          Text(
                            chapter.body,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                              height: 1.7,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: RomanticButton(
                label: 'لسه البداية... كملّي معايا 👀',
                icon: Icons.arrow_forward_rounded,
                onPressed: () {
                  Navigator.of(context).push(
                    heartPageRoute(
                      const AboutYouPage(),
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