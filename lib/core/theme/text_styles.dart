import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle title = TextStyle(
    fontSize: 42,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
    letterSpacing: -1,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 18,
    color: AppColors.textLight,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle question = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
    height: 1.2,
  );

  static const TextStyle buttonTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static const TextStyle buttonSubtitle = TextStyle(
    fontSize: 16,
    color: Colors.white70,
  );

  static const TextStyle hintTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static const TextStyle hintText = TextStyle(
    fontSize: 16,
    color: AppColors.textDark,
  );
}