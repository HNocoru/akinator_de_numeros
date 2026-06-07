import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class ProgressDots extends StatelessWidget {
  final int current;

  const ProgressDots({
    super.key,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: List.generate(
        current + 1,
        (index) {
          return Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
          );
        },
      ),
    );
  }
}