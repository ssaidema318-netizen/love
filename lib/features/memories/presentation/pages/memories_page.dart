import 'package:flutter/material.dart';

import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_entry.dart';
import '../../../quiz/presentation/pages/quiz_page.dart';

/// A single memory/photo entry.
/// TODO: put your real image files in assets/images/ and update the
/// paths + captions below (also listed in pubspec.yaml).
class Memory {
  final String imagePath;
  final String caption;

  const Memory({required this.imagePath, required this.caption});
}

const List<Memory> memories = [
  Memory(imagePath: '', caption: 'أحلى لحظة 😍'),
  Memory(imagePath: '', caption: 'يوم مليان ضحك 😂'),
  Memory(imagePath: '', caption: 'ذكرى مش هتتنسى'),
  Memory(imagePath: '', caption: 'اول خروجه بعد م اخترنا الشبكه'),
];

class MemoriesPage extends StatelessWidget {
  const MemoriesPage({super.key});

  void _openFullScreen(BuildContext context, Memory memory) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: _MemoryImage(path: memory.imagePath, height: 400),
            ),
            const SizedBox(height: 12),
            Text(
              memory.caption,
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Column(
                children: [
                  Text(
                    'ذكرياتنا 📸',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'دوسي على أي صورة تكبر 👆',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: memories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final memory = memories[index];
                  return AnimatedEntry(
                    index: index,
                    stagger: const Duration(milliseconds: 90),
                    child: GestureDetector(
                      onTap: () => _openFullScreen(context, memory),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: _MemoryImage(path: memory.imagePath),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            memory.caption,
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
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
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context)
                        .push(heartPageRoute(const QuizPage()));
                  },
                  child: const Text('كفاية حنية، يلا التالي 😌'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the memory image, or a graceful placeholder if the asset
/// hasn't been added yet — so the app never crashes on a missing photo.
class _MemoryImage extends StatelessWidget {
  final String path;
  final double? height;

  const _MemoryImage({required this.path, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: AppTheme.surface,
      child: Image.asset(
        path,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Center(
          child: Icon(
            Icons.image_outlined,
            color: AppTheme.textSecondary,
            size: 36,
          ),
        ),
      ),
    );
  }
}
