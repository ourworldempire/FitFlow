import 'dart:math';

class AriaMessageBank {
  AriaMessageBank._();
  static final _rng = Random();

  static const _correctMessages = [
    "That's it — hold that position.",
    "Perfect form, keep going.",
    "Nailed it.",
    "Great work — stay right there.",
  ];

  static const _correctionTemplates = [
    "Almost — {msg}",
    "Just a small fix — {msg}",
    "{msg}. You've got this.",
    "Try this — {msg}",
  ];

  static const _repMessages = [
    "One more down.",
    "Keep that rhythm.",
    "Strong rep.",
    "Nice one.",
  ];

  static const _sessionStartMessages = [
    "Let's go — I'm watching your form.",
    "Session started. Give me your best.",
    "Ready when you are.",
  ];

  static const _sessionEndMessages = [
    "Great session. Check your summary.",
    "That's a wrap. Nice work today.",
    "Done. Your form data is saved.",
  ];

  static String correct() =>
      _correctMessages[_rng.nextInt(_correctMessages.length)];

  static String correction(String rawMessage) {
    final template = _correctionTemplates[_rng.nextInt(_correctionTemplates.length)];
    final lower = rawMessage.isNotEmpty
        ? rawMessage[0].toLowerCase() + rawMessage.substring(1)
        : rawMessage;
    return template.replaceFirst('{msg}', lower);
  }

  static String rep() => _repMessages[_rng.nextInt(_repMessages.length)];

  static String sessionStart() =>
      _sessionStartMessages[_rng.nextInt(_sessionStartMessages.length)];

  static String sessionEnd() =>
      _sessionEndMessages[_rng.nextInt(_sessionEndMessages.length)];
}
