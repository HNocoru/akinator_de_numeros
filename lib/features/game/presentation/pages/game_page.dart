import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/app_colors.dart';

import '../viewmodels/game_viewmodel.dart';

import '../widgets/animated_dice.dart';
import '../widgets/answer_buttons.dart';
import '../widgets/game_header.dart';
import '../widgets/hint_card.dart';
import '../widgets/question_card.dart';
import '../widgets/soft_background.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<GameViewModel>(
          builder: (_, vm, _) {
            return SoftBackground(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height - 48,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          const GameHeader(),
                          const SizedBox(height: 24),
                          // ─────────────────────────────
                          // SELECTOR DE DIFICULTAD
                          // ─────────────────────────────
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _rangeButton(
                                label: '100',
                                onTap: () => vm.setRange(100),
                              ),
                              const SizedBox(width: 12),
                              _rangeButton(
                                label: '1K',
                                onTap: () => vm.setRange(1000),
                              ),
                              const SizedBox(width: 12),
                              _rangeButton(
                                label: '1M',
                                onTap: () => vm.setRange(1000000),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          Text(
                            vm.finished
                                ? '¡Ya adiviné tu número!'
                                : 'Estoy pensando en un número...',
                            style: const TextStyle(
                              fontSize: 22,
                              color: AppColors.textLight,
                            ),
                          ),
                          const SizedBox(height: 40),
                          AnimatedDice(number: vm.currentGuess),
                          const SizedBox(height: 40),
                          if (vm.finished)
                            Container(
                              padding: const EdgeInsets.all(28),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'Tu número es ${vm.currentGuess}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 38,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Encontrado en ${vm.step} pasos',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Máximo esperado: ${vm.maxSteps} pasos',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            QuestionCard(guess: vm.currentGuess),
                          const SizedBox(height: 30),
                          Text(
                            'Paso actual: ${vm.step}',
                            style: const TextStyle(
                              fontSize: 20,
                              color: AppColors.textLight,
                            ),
                          ),
                          const SizedBox(height: 36),
                          if (!vm.finished)
                            AnswerButtons(
                              onYes: vm.answerYes,
                              onNo: vm.answerNo,
                            ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 70,
                            child: OutlinedButton(
                              onPressed: vm.resetGame,
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'REINICIAR JUEGO',
                                style: TextStyle(
                                  fontSize: 20,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                          const HintCard(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _rangeButton({required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
