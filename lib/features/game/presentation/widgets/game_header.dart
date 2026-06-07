import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/app_colors.dart';
import '../viewmodels/game_viewmodel.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GameViewModel>();

    return Row(
      children: [

        // ─────────────────────────────
        // ICONO
        // ─────────────────────────────

        Container(
          width: 54,
          height: 54,

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),

          child: const Icon(Icons.casino_outlined),
        ),

        const SizedBox(width: 12),

        // ─────────────────────────────
        // TÍTULO
        // ─────────────────────────────

        Expanded(
          child: RichText(
            overflow: TextOverflow.ellipsis,

            text: const TextSpan(
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),

              children: [

                TextSpan(
                  text: 'Number',
                ),

                TextSpan(
                  text: 'AI',
                  style: TextStyle(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 12),

        // ─────────────────────────────
        // RANGO DINÁMICO
        // ─────────────────────────────

        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),

            child: FittedBox(
              fit: BoxFit.scaleDown,

              child: Text(
                '1 - ${vm.initialMax}',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}