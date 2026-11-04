import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class EndingPage extends StatefulWidget {
  const EndingPage({super.key});

  @override
  State<EndingPage> createState() => _EndingPageState();
}

class _EndingPageState extends State<EndingPage>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseScale;

  final List<_FloatingHeartData> _hearts = List.generate(
    8,
    (i) => _FloatingHeartData(
      leftFraction: Random().nextDouble(),
      delay: Duration(milliseconds: Random().nextInt(3000)),
      duration: Duration(milliseconds: 4000 + Random().nextInt(2500)),
      size: 14 + Random().nextDouble() * 18,
    ),
  );

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseScale = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          // Floating hearts drifting up in the background.
          for (final heart in _hearts) _FloatingHeart(data: heart),

          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _pulseScale,
                      child: const Icon(
                        Icons.favorite_rounded,
                        color: AppTheme.primary,
                        size: 90,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'إنتِ السبب في كل حاجة حلوة',
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'شكرًا إنك وصلتِ لآخر الرحلة دي معايا ❤️\n'
                      '(وشكرًا إنك مكسلتيش وسبتيها في النص 😂)',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textSecondary,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 40),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context)
                            .popUntil((route) => route.isFirst);
                      },
                      child: Text(
                        'ارجعي شوفيها تاني، إنتِ مش هتزهقي 😏',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppTheme.gold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingHeartData {
  final double leftFraction;
  final Duration delay;
  final Duration duration;
  final double size;

  _FloatingHeartData({
    required this.leftFraction,
    required this.delay,
    required this.duration,
    required this.size,
  });
}

/// A single heart that loops drifting from the bottom to the top of the
/// screen, fading in and out along the way.
class _FloatingHeart extends StatefulWidget {
  final _FloatingHeartData data;

  const _FloatingHeart({required this.data});

  @override
  State<_FloatingHeart> createState() => _FloatingHeartState();
}

class _FloatingHeartState extends State<_FloatingHeart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.data.duration,
    );

    Future.delayed(widget.data.delay, () {
      if (mounted) _controller.repeat();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = _controller.value;
            final top = constraints.maxHeight * (1 - t);
            // Fade in quickly, hold, then fade out near the top.
            final opacity = t < 0.15
                ? t / 0.15
                : t > 0.85
                    ? (1 - t) / 0.15
                    : 1.0;

            return Positioned(
              top: top - widget.data.size,
              left: constraints.maxWidth * widget.data.leftFraction,
              child: Opacity(
                opacity: opacity.clamp(0.0, 1.0),
                child: Icon(
                  Icons.favorite_rounded,
                  color: AppTheme.primary.withValues(alpha: 0.35),
                  size: widget.data.size,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
