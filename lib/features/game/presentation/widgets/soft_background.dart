import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class SoftBackground extends StatelessWidget {
  final Widget child;

  const SoftBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -120,
          left: -80,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.softGreen.withValues(alpha: 0.4),
            ),
          ),
        ),

        Positioned(
          bottom: -140,
          right: -100,
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.softCoral.withValues(alpha: 0.35),
            ),
          ),
        ),

        child,
      ],
    );
  }
}