import 'package:flutter/material.dart';

import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../message/presentation/pages/message_page.dart';

/// Represents one question in the personal quiz.
///
/// Each option has its own reaction so the app feels like
/// a real conversation rather than a normal multiple-choice quiz.
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final List<String> comments;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.comments,
  });
}

const List<QuizQuestion> quizQuestions = [
  QuizQuestion(
    question: 'إيه أكتر حاجة ممكن تحسن مزاجي في يوم وحش؟ 🥹',
    options: [
      'أكلة حلوة 🍕',
      'إني أتكلم معاكي ❤️',
      'النوم 😂',
      'أخرج أتمشى',
    ],
    correctIndex: 1,
    comments: [
      'الأكل بيحسن المزاج فعلًا... بس مش للدرجة دي 😂',
      'أيووووه ❤️ كده واضح إنك فاهماني فعلًا.',
      'النوم مهم طبعًا 😂 بس أنا مش دبدوب عشان أنام طول اليوم.',
      'حلوة المحاولة 😌 بس لسه معرفتي بيا محتاجة شوية مذاكرة.',
    ],
  ),

  QuizQuestion(
    question: 'لو خيرتيني بين خروجة حلوة وقعدة معاكي لوحدنا... أختار إيه؟ 👀',
    options: [
      'الخروجة طبعًا',
      'النوم 😂',
      'قعدة معاكي ❤️',
      'مش فارقة',
    ],
    correctIndex: 2,
    comments: [
      'الخروجة؟! 😭 يعني أنا فين من كل ده؟',
      'النوم تاني؟ 😂 بدأت أشك إنك عايزة تسيبيني وأنام.',
      'أيوه كده ❤️ القعدة معاكي تكسب أي خروجة.',
      'مش فارقة؟! لا كده الموضوع شخصي 😂.',
    ],
  ),

  QuizQuestion(
    question: 'إيه أكتر حاجة ممكن تخليني أضحك حتى وأنا متضايق؟ 😂',
    options: [
      'فيديوهات TikTok',
      'نكتة بايخة',
      'كلامك وهزارك ❤️',
      'الأكل',
    ],
    correctIndex: 2,
    comments: [
      'TikTok يساعد... بس إنتِ أقوى منه 😂.',
      'نكتة بايخة؟! طب دي محتاجة تجربتين مش تجربة واحدة 😭😂.',
      'بالظبط ❤️ عارفة إن كلامك وهزارك ليهم تأثير مش طبيعي.',
      'الأكل بيصلح حاجات كتير... بس مش دي 😂.',
    ],
  ),

  QuizQuestion(
    question: 'لو اتخانقنا... مين غالبًا هييجي يصالح التاني الأول؟ 😏',
    options: [
      'أنا طبعًا ❤️',
      'إنتِ',
      'هنفضل متخانقين أسبوع 😂',
      'هننسى إحنا اتخانقنا ليه',
    ],
    correctIndex: 0,
    comments: [
      'طبعًا أنا 😂❤️ مش هعرف أسيبك زعلانة مني أصلًا.',
      'إنتِ؟! 😂 طب وأنا مالي بقى؟',
      'أسبوع كامل؟ مستحيل... أنا هصالحك بعد 10 دقايق 😭.',
      'دي أكتر إجابة واقعية بصراحة 😂.',
    ],
  ),

  QuizQuestion(
    question: 'إيه أكتر حاجة بحبها فيكي؟ ❤️',
    options: [
      'ضحكتك',
      'طريقتك في الكلام',
      'شخصيتك',
      'كل دول... وده سؤال ملغّم أصلًا 😂❤️',
    ],
    correctIndex: 3,
    comments: [
      'بحبها طبعًا... بس وقعتِ في الفخ 😂❤️.',
      'دي واحدة من الحاجات اللي بحبها فيكي، بس مش الإجابة كلها.',
      'شخصيتك فعلًا ❤️ بس السؤال كان ملغّم.',
      'أيوه 😂❤️ أخيرًا حد فهم اللعبة... مفيش حاجة واحدة فيكي أختارها.',
    ],
  ),

  QuizQuestion(
    question: 'لو كان عندي يوم كامل أقضيه معاكي، هختار نعمل إيه؟ 🥰',
    options: [
      'نسافر مكان جديد',
      'نتفرج على فيلم',
      'نقعد نتكلم بالساعات',
      'أي حاجة... المهم معاكي ❤️',
    ],
    correctIndex: 3,
    comments: [
      'السفر معاكي حلو جدًا... بس مش لازم نستنى السفر عشان أبقى مبسوط ❤️.',
      'فيلم؟ حلو... بس غالبًا هنقعد نتكلم وننسى الفيلم أصلًا 😂.',
      'دي من الحاجات اللي بحبها جدًا... بس الإجابة أكبر من كده ❤️.',
      'بالظبط 🥹❤️ المكان مش هو المهم... المهم إنتِ تكوني فيه.',
    ],
  ),

  QuizQuestion(
    question: 'إيه أكتر حاجة ممكن أفتكرها عنك حتى لو عدّى وقت طويل؟ 🥹',
    options: [
      'أول مرة اتكلمنا',
      'ضحكتك',
      'موقف حصل بينا',
      'كل تفاصيلك الصغيرة ❤️',
    ],
    correctIndex: 3,
    comments: [
      'أكيد مش هنسى البداية... بس الحكاية أكبر من أول مرة.',
      'ضحكتك صعب جدًا تتنسي ❤️.',
      'في مواقف فعلًا مستحيل أنساها 😂❤️.',
      'أيوه ❤️ التفاصيل الصغيرة بتاعتك هي اللي بتخليكي إنتِ.',
    ],
  ),

  QuizQuestion(
    question: 'لو سألتيني: "إيه أكتر حاجة بتحبها في وجودي؟" هقولك إيه؟ 👀',
    options: [
      'إنك بتضحكيني',
      'إن وجودك بيطمنّي',
      'إنك بتخلّي اليوم أحلى',
      'كل اللي فات ❤️',
    ],
    correctIndex: 3,
    comments: [
      'دي حقيقة ❤️ بس لسه فيه أكتر.',
      'بالظبط... وجودك لوحده بيعمل فرق كبير.',
      'ودي حقيقة تانية ❤️ اليوم بيبقى مختلف لما تكوني فيه.',
      'أيوه ❤️ وجودك مش حاجة واحدة أقدر أوصفها.',
    ],
  ),

  QuizQuestion(
    question: 'مين الشخص اللي ممكن أفضفضله من غير ما أخاف إنه يحكم عليا؟ 🫶',
    options: [
      'صحابي',
      'أي حد',
      'إنتِ ❤️',
      'محدش 😂',
    ],
    correctIndex: 2,
    comments: [
      'صحابي مهمين طبعًا... بس السؤال كان محدد 😂.',
      'أي حد؟! 😭 لا كده أنا محتاج أراجع حساباتي.',
      'بالظبط ❤️ عشان معاكي بحس إني أقدر أكون على طبيعتي.',
      'حتى لو محدش... إنتِ الاستثناء ❤️.',
    ],
  ),

  QuizQuestion(
    question: 'والسؤال الأهم... أنا عملت التطبيق ده ليه؟ 👀❤️',
    options: [
      'كنت زهقان',
      'بلا هدف',
      'عشان أجرب فكرة جديدة',
      'عشان إنتِ تستاهلي حاجة معمولة مخصوص ليكي ❤️',
    ],
    correctIndex: 3,
    comments: [
      'لو كنت زهقان مكنتش تعبت في كل ده 😂❤️.',
      'زعلت مش هتراضي الا ببوسة😏.',
      'الفكرة حلوة... بس كان لازم تكون مخصوص ليكي.',
      'بالظبط ❤️ عشان إنتِ مش أي حد، ومكنتش عايز أديكي حاجة عادية.',
    ],
  ),

  QuizQuestion(
    question: 'آخر سؤال... إيه أكلتي المفضلة؟ 👀🍽️',
    options: [
      'محشي',
      'كشري',
      'مكرونة',
      'فراخ',
    ],
    correctIndex: 0,
    comments: [
      'أيووووه 😂❤️ أخيرًا وصلنا لسؤال سهل.',
      'كشري؟! 😭 بعد كل اللي عملتهولك ولسه مش عارفة؟',
      'مكرونة حلوة... بس لأ 😂.',
      'فراخ؟! طب أنا هعتبر إنك جعانة ومش مركزة 😂.',
    ],
  ),
];

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;

  bool _answered = false;
  bool _finished = false;

  String? _answerComment;

  void _selectOption(int optionIndex) {
    if (_answered) return;

    final question = quizQuestions[_currentIndex];
    final isCorrect = optionIndex == question.correctIndex;

    setState(() {
      _selectedOption = optionIndex;
      _answered = true;
      _answerComment = question.comments[optionIndex];

      if (isCorrect) {
        _score++;
      }
    });
  }

  void _goNext() {
    if (_currentIndex == quizQuestions.length - 1) {
      setState(() {
        _finished = true;
      });

      return;
    }

    setState(() {
      _currentIndex++;
      _selectedOption = null;
      _answerComment = null;
      _answered = false;
    });
  }

  String get _resultMessage {
    final ratio = _score / quizQuestions.length;

    if (ratio == 1) {
      return 'إيه ده؟! 😭❤️\nفاهماني أكتر ما أنا فاهم نفسي.\nواضح إن الموضوع ده محتاج تحقيق رسمي 😂';
    }

    if (ratio >= 0.8) {
      return 'مش عارف أقولك إيه 😂❤️\nواضح إنك مركزة معايا جدًا.\nبس لسه فيه حاجات صغيرة محتاجة تعرفيها.';
    }

    if (ratio >= 0.5) {
      return 'مش وحش خالص 😌❤️\nعدّيتي الاختبار بنجاح نسبي 😂\nبس هنحتاج شوية وقت مذاكرة زيادة.';
    }

    return 'بصي... 😂\nأنا مش زعلان، بس واضح إننا محتاجين نقعد نتكلم شوية.\nوعندي استعداد أشرحلك كل حاجة بنفسي ❤️';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (_finished) {
      return _buildResultPage(textTheme);
    }

    final question = quizQuestions[_currentIndex];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildProgressHeader(textTheme),

              const SizedBox(height: 18),

              _buildProgressBar(),

              const SizedBox(height: 28),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 450),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) {
                    final slide = Tween<Offset>(
                      begin: const Offset(0.12, 0),
                      end: Offset.zero,
                    ).animate(animation);

                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: slide,
                        child: child,
                      ),
                    );
                  },
                  child: SingleChildScrollView(
                    key: ValueKey(_currentIndex),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          question.question,
                          textAlign: TextAlign.center,
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            height: 1.35,
                          ),
                        ),

                        const SizedBox(height: 32),

                        ...List.generate(
                          question.options.length,
                          (i) => _buildOption(
                            question: question,
                            optionIndex: i,
                            textTheme: textTheme,
                          ),
                        ),

                        if (_answered) ...[
                          const SizedBox(height: 8),
                          _buildAnswerComment(textTheme),
                        ],
                      ],
                    ),
                  ),
                ),
              ),

              if (_answered) ...[
                const SizedBox(height: 16),
                _buildNextButton(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressHeader(TextTheme textTheme) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'سؤال ${_currentIndex + 1} من ${quizQuestions.length}',
            style: textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ),
        Text(
          '❤️ $_score',
          style: textTheme.bodySmall?.copyWith(
            color: AppTheme.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    final progress = (_currentIndex + 1) / quizQuestions.length;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: LinearProgressIndicator(
        value: progress,
        minHeight: 6,
        backgroundColor: AppTheme.surface,
        valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
      ),
    );
  }

  Widget _buildOption({
    required QuizQuestion question,
    required int optionIndex,
    required TextTheme textTheme,
  }) {
    final isSelected = _selectedOption == optionIndex;
    final isCorrect = optionIndex == question.correctIndex;

    Color borderColor = AppTheme.primary.withValues(alpha: 0.25);
    Color backgroundColor = AppTheme.surface;
    IconData? trailingIcon;

    if (_answered) {
      if (isCorrect) {
        borderColor = Colors.green;
        backgroundColor = Colors.green.withValues(alpha: 0.12);
        trailingIcon = Icons.check_circle_rounded;
      } else if (isSelected) {
        borderColor = Colors.red;
        backgroundColor = Colors.red.withValues(alpha: 0.12);
        trailingIcon = Icons.cancel_rounded;
      }
    } else if (isSelected) {
      borderColor = AppTheme.primary;
      backgroundColor = AppTheme.primary.withValues(alpha: 0.1);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: _answered ? null : () => _selectOption(optionIndex),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            vertical: 17,
            horizontal: 18,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
              width: isSelected || (_answered && isCorrect) ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  question.options[optionIndex],
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 10),
                Icon(
                  trailingIcon,
                  size: 22,
                  color: isCorrect ? Colors.green : Colors.red,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnswerComment(TextTheme textTheme) {
    final isCorrect =
        _selectedOption == quizQuestions[_currentIndex].correctIndex;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0, 1),
          child: Transform.scale(
            scale: 0.92 + (value * 0.08),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isCorrect
              ? Colors.green.withValues(alpha: 0.10)
              : AppTheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isCorrect
                ? Colors.green.withValues(alpha: 0.35)
                : AppTheme.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isCorrect ? '🥰' : '😂',
              style: const TextStyle(fontSize: 25),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _answerComment!,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.55,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    final isLastQuestion =
        _currentIndex == quizQuestions.length - 1;

    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppTheme.primary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: _goNext,
        child: Text(
          isLastQuestion ? 'خلاص... وريني النتيجة 👀❤️' : 'التالي 😌',
        ),
      ),
    );
  }

  Widget _buildResultPage(TextTheme textTheme) {
    final percentage =
        ((_score / quizQuestions.length) * 100).round();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutBack,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: child,
                  );
                },
                child: const Icon(
                  Icons.favorite_rounded,
                  color: AppTheme.primary,
                  size: 80,
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'خلصتي الامتحان ❤️',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                '$_score from ${quizQuestions.length}',
                style: textTheme.displaySmall?.copyWith(
                  color: AppTheme.gold,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                '$percentage%',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.primary.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  _resultMessage,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    height: 1.7,
                  ),
                ),
              ),

              const SizedBox(height: 36),

              SizedBox(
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
                    Navigator.of(context).push(
                      heartPageRoute(const MessagePage()),
                    );
                  },
                  child: const Text(
                    'كفاية امتحانات... فيه رسالة ليكي 💌',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}