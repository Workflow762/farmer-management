import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2E7D32); // Forest Green
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);
  
  static const Color secondary = Color(0xFF1565C0); // Premium Blue
  static const Color accent = Color(0xFFFFA000); // Amber Accent
  
  static const Color background = Color(0xFFF1F8E9); // Light Greenish Grey
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFC62828);
  
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  
  static const LinearGradient greenGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
