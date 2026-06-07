import 'dart:math';

import 'package:flutter/material.dart';

class GameViewModel extends ChangeNotifier {

  // ─────────────────────────────
  // CONFIGURACIÓN
  // ─────────────────────────────

  int initialMin = 1;
  int initialMax = 100;

  // ─────────────────────────────
  // ESTADO ACTUAL
  // ─────────────────────────────

  int min = 1;
  int max = 100;

  int currentGuess = 50;

  int step = 0;

  bool finished = false;

  // ─────────────────────────────
  // CAMBIAR RANGO
  // ─────────────────────────────

  void setRange(int newMax) {
    initialMin = 1;
    initialMax = newMax;

    resetGame();
  }

  // ─────────────────────────────
  // RESPUESTAS
  // ─────────────────────────────

  void answerYes() {
    min = currentGuess + 1;
    _calculate();
  }

  void answerNo() {
    max = currentGuess;
    _calculate();
  }

  // ─────────────────────────────
  // RESET
  // ─────────────────────────────

  void resetGame() {
    min = initialMin;
    max = initialMax;

    currentGuess = ((min + max) / 2).floor();

    step = 0;

    finished = false;

    notifyListeners();
  }

  // ─────────────────────────────
  // BÚSQUEDA BINARIA
  // ─────────────────────────────

  void _calculate() {
    step++;

    if (min >= max) {
      currentGuess = min;
      finished = true;
    } else {
      currentGuess = ((min + max) / 2).floor();
    }

    notifyListeners();
  }

  // ─────────────────────────────
  // INFORMACIÓN
  // ─────────────────────────────

  int get maxSteps {
    return (log(initialMax) / log(2)).ceil();
  }

  String get currentRange {
    return '$initialMin - $initialMax';
  }

  String get question {
    return '¿Tu número es mayor que $currentGuess?';
  }
}