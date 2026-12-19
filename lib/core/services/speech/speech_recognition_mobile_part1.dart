part of 'speech_recognition_mobile.dart';

extension SpeechRecognitionMobileMethodsPart1 on SpeechRecognitionMobile {
  Future<void> _startListenSession() async {
    if (_userStopped || _speech == null) return;

    try {
      String targetLocale = 'id-ID';
      try {
        final locales = await _speech!.locales();
        final id = locales.where((l) {
          final loc = l.localeId.toLowerCase().replaceAll('_', '-');
          return loc.startsWith('id') || loc.startsWith('in');
        }).firstOrNull;
        if (id != null) {
          targetLocale = id.localeId.replaceAll('_', '-');
        }
      } catch (_) {}

      await _speech!.listen(
        onResult: _handleResult,
        localeId: targetLocale,
        listenFor: const Duration(minutes: 5),
        pauseFor: const Duration(seconds: 5),
        listenOptions: stt.SpeechListenOptions(
          listenMode: stt.ListenMode.dictation,
          cancelOnError: false,
          partialResults: true,
          onDevice: false,
        ),
      );
    } catch (_) {}
  }

  void _handleResult(SpeechRecognitionResult result) {
    if (_userStopped || _currentOnResult == null) return;

    String words = result.recognizedWords;

    for (final alt in result.alternates) {
      final altLower = alt.recognizedWords.toLowerCase();
      if (altLower.contains('matcha') ||
          altLower.contains('maca') ||
          altLower.contains('macha') ||
          altLower.contains('mat cha') ||
          altLower.contains('macca') ||
          altLower.contains('matca')) {
        words = alt.recognizedWords;
        break;
      }
    }

    words = words.trim();

    if (result.finalResult) {
      if (words.isNotEmpty) {
        if (_accumulatedText.isNotEmpty && !_accumulatedText.endsWith(' ')) {
          _accumulatedText += ' ';
        }
        _accumulatedText += words;
      }
      _currentUtterance = '';
      _currentOnResult!(_accumulatedText.trim(), true);
    } else {
      _currentUtterance = words;
      final preview = _accumulatedText.isEmpty
          ? _currentUtterance
          : '$_accumulatedText $_currentUtterance';
      _currentOnResult!(preview.trim(), false);
    }
  }

  void _handleError(SpeechRecognitionError errorNotification) {
    if (_userStopped) return;

    final err = errorNotification.errorMsg.toLowerCase();
    if (err.contains('no_match') || err.contains('timeout') || err.contains('speech_timeout')) {
      _restartListeningIfNeeded();
      return;
    }

    _isListening = false;
    if (_currentOnError != null) {
      _currentOnError!('Gagal menangkap suara: ${errorNotification.errorMsg}');
    }
    if (_currentOnDone != null) {
      _currentOnDone!();
    }
  }

  void _handleStatus(String status) {
    if (status == 'done' || status == 'notListening') {
      if (!_userStopped && _isListening) {
        _restartListeningIfNeeded();
      } else if (_userStopped) {
        _isListening = false;
        if (_currentOnDone != null) {
          _currentOnDone!();
        }
      }
    }
  }

  void _restartListeningIfNeeded() {
    if (_userStopped || !_isListening || _speech == null) return;

    Future.delayed(const Duration(milliseconds: 250), () {
      if (!_userStopped && _isListening && _speech != null && !_speech!.isListening) {
        _startListenSession();
      }
    });
  }
}
