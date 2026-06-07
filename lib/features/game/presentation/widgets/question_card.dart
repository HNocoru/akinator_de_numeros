import 'package:akinator_de_numeros/core/theme/text_styles.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class QuestionCard extends StatelessWidget {
  final int guess;

  const QuestionCard({
    super.key,
    required this.guess,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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

      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppTextStyles.question.copyWith(
            fontSize: guess.toString().length > 4 ? 26 : 34,
          ),
          children: [
            const TextSpan(text: '¿Tu número es '),

            const TextSpan(
              text: 'mayor',
              style: TextStyle(
                color: AppColors.primary,
              ),
            ),

            TextSpan(text: ' que $guess?'),
          ],
        ),
      ),
    );
  }
}