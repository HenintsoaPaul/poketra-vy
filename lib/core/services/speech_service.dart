import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// Wraps [SpeechToText] and forces on-device recognition so voice audio
/// never leaves the phone. On Android 12+ this is enforced by the OS
/// (a local-only recognizer is used); on older Android versions it is a
/// best-effort request the platform recognizer may not fully honor.
/// Callers should treat [SpeechRecognitionError] via [onError] as a signal
/// to fall back to manual entry rather than retrying.
class SpeechService {
  final SpeechToText _speechToText = SpeechToText();
  bool _isEnabled = false;

  Future<bool> init({void Function(SpeechRecognitionError)? onError}) async {
    _isEnabled = await _speechToText.initialize(onError: onError);
    return _isEnabled;
  }

  Future<void> startListening({
    required Function(String) onResult,
    Function(double)? onSoundLevelChange,
  }) async {
    if (!_isEnabled) return;
    await _speechToText.listen(
      onResult: (result) {
        onResult(result.recognizedWords);
      },
      onSoundLevelChange: onSoundLevelChange,
      listenOptions: SpeechListenOptions(onDevice: true),
    );
  }

  Future<void> stopListening() async {
    await _speechToText.stop();
  }

  bool get isListening => _speechToText.isListening;
  bool get isEnabled => _isEnabled;
}
