import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlue,
    fontFamily: 'Inter',
    letterSpacing: -0.5,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    fontFamily: 'Inter',
    letterSpacing: -0.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
    fontFamily: 'Inter',
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.neutralGray,
    fontFamily: 'Inter',
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.neutralGray,
    fontFamily: 'Inter',
    height: 1.5,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 14,
    color: AppColors.neutralGray,
    fontFamily: 'Inter',
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: 'Inter',
  );

  static const TextStyle currency = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    fontFamily: 'Inter',
    letterSpacing: -0.5,
  );
}
