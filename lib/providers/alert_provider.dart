import 'package:flutter/material.dart';

class AlertProvider extends ChangeNotifier {
  bool _isListening = false;
  int _timerSeconds = 15;
  bool _alertTriggered = false;

  bool get isListening => _isListening;
  int get timerSeconds => _timerSeconds;
  bool get alertTriggered => _alertTriggered;

  get isAlertModeOn => null;

  void startListening() {
    _isListening = true;
    _alertTriggered = false;
    _timerSeconds = 15;
    notifyListeners();
  }

  void triggerAlert() {
    _alertTriggered = true;
    _isListening = false;
    notifyListeners();
  }

  void cancelAlert() {
    _alertTriggered = false;
    _isListening = false;
    notifyListeners();
  }

  void decrementTimer() {
    if (_timerSeconds > 0) {
      _timerSeconds--;
      notifyListeners();
    }
  }

  void resetTimer() {
    _timerSeconds = 15;
    notifyListeners();
  }

  void confirmAlert() {
    _alertTriggered = false;
    _isListening = false;
    notifyListeners();
  }

  void stopListening() {
    _isListening = false;
    notifyListeners();
  }
}
