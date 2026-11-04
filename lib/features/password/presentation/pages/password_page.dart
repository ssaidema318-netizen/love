import 'package:flutter/material.dart';

import '../../../../core/content/app_content.dart';
import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../opening/presentation/pages/opening_page.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation;

  String? _errorText;

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _shakeAnimation = TweenSequence<double>(
      [
        TweenSequenceItem(
          tween: Tween(begin: 0, end: -10),
          weight: 1,
        ),
        TweenSequenceItem(
          tween: Tween(begin: -10, end: 10),
          weight: 2,
        ),
        TweenSequenceItem(
          tween: Tween(begin: 10, end: -6),
          weight: 2,
        ),
        TweenSequenceItem(
          tween: Tween(begin: -6, end: 0),
          weight: 1,
        ),
      ],
    ).animate(
      CurvedAnimation(
        parent: _shakeController,
        curve: Curves.linear,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _submit() {
    final input = _controller.text.trim();

    if (input == AppContent.correctPassword) {
      Navigator.of(context).pushReplacement(
        heartPageRoute(const OpeningPage()),
      );

      return;
    }

    setState(() {
      _errorText = 'مممم... لأ 😏 جربي تاني يا ${AppContent.herName}';
    });

    _shakeController.forward(from: 0);

    _controller.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: AnimatedBuilder(
              animation: _shakeAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(_shakeAnimation.value, 0),
                  child: child,
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock_rounded,
                    color: AppTheme.gold,
                    size: 60,
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'استني يا ${AppContent.herName}... 👀',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'الدخول مقفول 🔐',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge?.copyWith(
                      color: AppTheme.secondary,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    AppContent.passwordHint,
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 32),

                  TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    obscureText: true,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    style: textTheme.bodyLarge,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppTheme.surface,
                      hintText: 'اكتبي الباسورد',
                      hintStyle: TextStyle(
                        color: AppTheme.textSecondary,
                      ),
                      errorText: _errorText,
                      errorMaxLines: 2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _submit,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('يلا افتحي 🚪'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}