import 'package:flutter/material.dart';

import '../../../../core/navigation/page_transitions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../ending/presentation/pages/ending_page.dart';

/// TODO: replace this with your real message/letter.
const String personalMessage =
    '''مش عارف إذا كنت هعرف أقول الكلام ده بالطريقة اللي جوايا فعلًا، 
بس يمكن دي أول مرة أحاول أكتبلك كل اللي بحسه من غير ما أهرب منه بهزار أو أغير الموضوع.

أنا مش عارف إمتى بالظبط الموضوع اتغير...
إمتى وجودك بقى حاجة بفرق معاها في يومي،
وإمتى بقيت ألاحظ تفاصيل صغيرة فيكي يمكن إنتِ نفسك مش واخدة بالك منها.

بس اللي أعرفه إنك بقيتي شخص مختلف بالنسبالي.

مش عشان إنك كاملة، ولا عشان كل حاجة فيكي مثالية...
بالعكس، يمكن أكتر حاجة بحبها إنك إنتِ.
بطريقتك، بكلامك، بضحكتك، بعندك، وحتى بالحاجات اللي ممكن تضايقني منك أوقات.

أنا بحب الإحساس اللي بييجي مع وجودك.
الإحساس إني مش محتاج أمثل أو أكون شخص تاني عشان أبقى كويس في عينك.

وممكن أكون مش بعرف أقول ده كل مرة،
وممكن أوقات هزارى يخليكي مش عارفة أنا بتكلم جد ولا لأ،
بس الحقيقة إن ورا كل الهزار ده مشاعر حقيقية جدًا.

أنا مش عايز أوعدك بوعود كبيرة وأقولك إني هخلي كل أيامك حلوة،
لأني عارف إن الحياة مش كده.

بس أقدر أقولك إني لو فضلتِ في حياتي،
هحاول أكون الشخص اللي وجوده يطمنك،
اللي تسمعيه وقت ما تكوني مبسوطة،
واللي تلاقيه وقت ما الدنيا تبقى تقيلة عليكي.

ومش عايزك تحسي إنك مطالبة تردي على الكلام ده بطريقة معينة،
ولا حتى إنك لازم تقولي أي حاجة.

أنا بس كان نفسي في يوم تعرفي الحقيقة دي:

أنا فعلًا بحبك...
مش حب اللحظة،
ولا حب الكلام الحلو وخلاص.

بحبك بالطريقة اللي خلتني أعمل كل الرحلة دي،
وأفكر في كل تفصيلة،
وأحاول أخليكي توصلي لآخر الشاشة عشان أقولك الكلام اللي مكنتش عارف أقوله في وشك.

ولو في حاجة واحدة أتمنى تفضلي فاكرها بعد ما تقفلي التطبيق ده،
فهي إن في شخص هنا...
شايفك،
مقدّرك،
وفرحان جدًا إنك دخلتي حياته.

وأيوه...
إنتِ فعلًا السبب. ❤️''';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage>
    with TickerProviderStateMixin {
  bool _revealed = false;

  late final AnimationController _revealController;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  late final AnimationController _wiggleController;
  late final Animation<double> _wiggle;

  @override
  void initState() {
    super.initState();

    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _revealController, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.85, end: 1).animate(
      CurvedAnimation(parent: _revealController, curve: Curves.easeOutBack),
    );

    _wiggleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _wiggle = Tween<double>(begin: -0.06, end: 0.06).animate(
      CurvedAnimation(parent: _wiggleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _revealController.dispose();
    _wiggleController.dispose();
    super.dispose();
  }

  void _reveal() {
    if (_revealed) return;
    _wiggleController.stop();
    setState(() => _revealed = true);
    _revealController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
  child: LayoutBuilder(
    builder: (context, constraints) {
      return SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!_revealed)
                  GestureDetector(
                    onTap: _reveal,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedBuilder(
                          animation: _wiggle,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: _wiggle.value,
                              child: child,
                            );
                          },
                          child: const Icon(
                            Icons.mail_rounded,
                            color: AppTheme.gold,
                            size: 90,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          'رسالة ليكِ 💌',
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'دوسي هنا... مستنية إيه؟ 👆',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  FadeTransition(
                    opacity: _fade,
                    child: ScaleTransition(
                      scale: _scale,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppTheme.primary.withValues(
                                  alpha: 0.3,
                                ),
                              ),
                            ),
                            child: Text(
                              personalMessage,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyLarge?.copyWith(
                                height: 1.8,
                              ),
                            ),
                          ),

                          const SizedBox(height: 32),

                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: AppTheme.primary,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  heartPageRoute(
                                    const EndingPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                'يلا آخر حاجة 🥹',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  ),
),
    );
  }
}
