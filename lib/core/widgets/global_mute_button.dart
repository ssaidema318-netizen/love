import 'package:flutter/material.dart';

import '../audio/music_service.dart';
import '../theme/app_theme.dart';

class GlobalMuteButton extends StatelessWidget {
  const GlobalMuteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 0,
      child: SafeArea(
        child: Material(
          type: MaterialType.transparency, // إضافة Material شفاف لتفادي أخطاء الرسم
          child: ValueListenableBuilder<bool>(
            valueListenable: MusicService.instance.isMuted,
            builder: (context, isMuted, _) {
              return IconButton(
                onPressed: MusicService.instance.toggleMute,
                icon: Icon(
                  isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                  color: AppTheme.textSecondary,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}