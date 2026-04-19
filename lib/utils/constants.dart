import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Personal Finance Dashboard';
  static const String appVersion = '1.0.0';

  // Categories
  static const List<String> incomeCategories = [
    'Gaji',
    'Bonus',
    'Investasi',
    'Bisnis',
    'Freelance',
    'Lainnya',
  ];

  static const List<String> expenseCategories = [
    'Makanan & Minuman',
    'Transportasi',
    'Belanja',
    'Tagihan',
    'Hiburan',
    'Kesehatan',
    'Pendidikan',
    'Lainnya',
  ];

  // Icons for Categories
  static const Map<String, IconData> categoryIcons = {
    'Gaji': Icons.account_balance_wallet,
    'Bonus': Icons.card_giftcard,
    'Investasi': Icons.trending_up,
    'Bisnis': Icons.business_center,
    'Freelance': Icons.laptop_mac,
    'Makanan & Minuman': Icons.restaurant,
    'Transportasi': Icons.directions_car,
    'Belanja': Icons.shopping_cart,
    'Tagihan': Icons.receipt,
    'Hiburan': Icons.movie,
    'Kesehatan': Icons.local_hospital,
    'Pendidikan': Icons.school,
    'Lainnya': Icons.more_horiz,
  };

  // Padding & Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
}
