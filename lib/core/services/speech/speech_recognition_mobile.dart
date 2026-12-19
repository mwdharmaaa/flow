import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'speech_recognition_interface.dart';
part 'speech_recognition_mobile_get_speech_recognition.dart';
part 'speech_recognition_mobile_part1.dart';

class SpeechRecognitionMobile implements SpeechRecognitionInterface {
  stt.SpeechToText? _speech;
  bool _isInitialized = false;
  bool _isListening = false;
  bool _userStopped = false;

  String _accumulatedText = '';
  String _currentUtterance = '';

  SpeechResultCallback? _currentOnResult;
  SpeechErrorCallback? _currentOnError;
  VoidCallback? _currentOnDone;

  @override
  bool get isSupported => true;

  @override
  void startListening({
    required SpeechResultCallback onResult,
    required SpeechErrorCallback onError,
    VoidCallback? onDone,
  }) async {
    _userStopped = false;
    _accumulatedText = '';
    _currentUtterance = '';
    _currentOnResult = onResult;
    _currentOnError = onError;
    _currentOnDone = onDone;

    try {
      _speech ??= stt.SpeechToText();

      if (!_isInitialized) {
        _isInitialized = await _speech!.initialize(
          onError: _handleError,
          onStatus: _handleStatus,
        );
      }

      if (!_isInitialized) {
        _isListening = false;
        onError('Izin mikrofon tidak diberikan atau pengenalan suara tidak didukung.');
        return;
      }

      _isListening = true;
      await _startListenSession();
    } catch (e) {
      _isListening = false;
      onError('Terjadi kendala saat memulai mikrofon: $e');
    }
  }

  @override
  void stopListening() {
    _userStopped = true;
    _isListening = false;
    try {
      _speech?.stop();
    } catch (_) {}
  }
}
