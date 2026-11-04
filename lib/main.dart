import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/widgets/global_mute_button.dart';
import 'features/password/presentation/pages/password_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const FofyApp());
}

class FofyApp extends StatelessWidget {
  const FofyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'إنتِ السبب',
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme, // 1. تفعيل darkTheme
      themeMode: ThemeMode.dark,     // 2. إجبار التطبيق على الوضع الداكن دائماً
      home: const PasswordPage(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl, // لضمان اتجاه النصوص والزر
          child: Stack(
            children: [
              child ?? const SizedBox.shrink(),
              // 3. تحديد موضع زر الصوت حتى لا يمتد ويغطي الشاشة
              const Positioned(
                top: 40,
                left: 20,
                child: GlobalMuteButton(),
              ),
            ],
          ),
        );
      },
    );
  }
}