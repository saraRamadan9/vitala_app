import 'dart:async';
import 'package:flutter/material.dart';

class VerifyLogic {
  final List<TextEditingController> controllers =
      List.generate(4, (_) => TextEditingController());

  final List<FocusNode> focusNodes =
      List.generate(4, (_) => FocusNode());

  Timer? timer;

  int secondsRemaining = 179;
  bool canResend = false;
  bool isLoading = false;

  final VoidCallback onStateChanged;

  VerifyLogic({required this.onStateChanged});

  String get timerText {
    int min = secondsRemaining ~/ 60;
    int sec = secondsRemaining % 60;

    return "${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  }

  String get otpCode =>
      controllers.map((c) => c.text).join();

  bool get isOtpComplete =>
      controllers.every((c) => c.text.length == 1);

  void startTimer() {
    timer?.cancel();

    secondsRemaining = 179;
    canResend = false;

    onStateChanged();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsRemaining <= 1) {
        secondsRemaining = 0;
        canResend = true;
        t.cancel();
      } else {
        secondsRemaining--;
      }

      onStateChanged();
    });
  }

  void onDigitChanged(int index, String value, BuildContext context) {
    if (value.isNotEmpty) {
      if (index < 3) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    } else {
      if (index > 0) {
        focusNodes[index - 1].requestFocus();
      }
    }

    onStateChanged();
  }

  void dispose() {
    timer?.cancel();

    for (var c in controllers) {
      c.dispose();
    }

    for (var f in focusNodes) {
      f.dispose();
    }
  }
}