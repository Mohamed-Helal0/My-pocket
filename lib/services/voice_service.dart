import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceService {
  final stt.SpeechToText _speech = stt.SpeechToText();

  Future<bool> initialize() async {
    return _speech.initialize();
  }

  Future<String> listen() async {
    final result = await _speech.listen(onResult: (val) {});
    // TODO: collect text from result
    return '';
  }

  void stop() {
    _speech.stop();
  }
}
