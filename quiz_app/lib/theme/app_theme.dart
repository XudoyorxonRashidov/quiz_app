import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFEDEDED);
  static const cardWhite = Color(0xFFFFFFFF);
  static const teal = Color(0xFF14C0B6);
  static const textDark = Color(0xFF1A1A1A);
  static const textGrey = Color(0xFF8C8C8C);
  static const gold = Color(0xFFFFB020);
}

class AppTextStyles {
  static const greeting = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const subGreeting = TextStyle(
    fontSize: 14,
    color: AppColors.textGrey,
  );

  static const sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const statLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  static const statValue = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.teal,
  );

  static const cardTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.teal,
  );

  static const cardSubtitle = TextStyle(
    fontSize: 13,
    color: AppColors.textDark,
  );
}
