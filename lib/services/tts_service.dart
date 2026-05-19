import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _tts = FlutterTts();
  bool _speaking = false;
  String? _lastMessage;

  Future<void> init() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.05);
    _tts.setCompletionHandler(() => _speaking = false);
  }

  Future<void> speak(String message) async {
    if (message == _lastMessage) return;
    if (_speaking) await _tts.stop();
    _lastMessage = message;
    _speaking = true;
    await _tts.speak(message);
  }

  Future<void> stop() async {
    _speaking = false;
    _lastMessage = null;
    await _tts.stop();
  }

  void dispose() {
    _tts.stop();
  }
}
