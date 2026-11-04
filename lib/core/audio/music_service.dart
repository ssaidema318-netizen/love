import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

/// Plays the app's background track once and keeps it running across
/// every screen until the app closes. This is a singleton on purpose —
/// each page used to own its own AudioPlayer, so the music died the
/// moment you navigated away. Now there's exactly one player for the
/// whole app lifetime, started once from OpeningPage.
class MusicService {
  MusicService._();
  static final MusicService instance = MusicService._();

  final AudioPlayer _player = AudioPlayer();
  final ValueNotifier<bool> isMuted = ValueNotifier<bool>(false);

  bool _started = false;

  Future<void> start({String asset = 'audio/intro.mp3'}) async {
    if (_started) return;
    _started = true;
    try {
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.play(AssetSource(asset));
    } catch (e) {
      debugPrint('MusicService: failed to start audio -> $e');
    }
  }

  Future<void> toggleMute() async {
    isMuted.value = !isMuted.value;
    try {
      await _player.setVolume(isMuted.value ? 0 : 1);
    } catch (e) {
      debugPrint('MusicService: failed to toggle volume -> $e');
    }
  }

  /// Only call this when the whole app is shutting down — never from a
  /// single page's dispose(), or the music dies with that page again.
  Future<void> disposeService() async {
    await _player.dispose();
  }
}
