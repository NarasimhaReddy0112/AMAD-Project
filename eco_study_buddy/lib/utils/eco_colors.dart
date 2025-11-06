import 'package:flutter/material.dart';

class EcoColors {
  // Eco-friendly green palette
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF4CAF50);
  static const Color darkGreen = Color(0xFF1B5E20);
  static const Color leafGreen = Color(0xFF66BB6A);
  
  // Earth tones
  static const Color earthBrown = Color(0xFF5D4037);
  static const Color sandBeige = Color(0xFFF5F5DC);
  static const Color skyBlue = Color(0xFF81C784);
  
  // Sustainable UI colors
  static const Color background = Color(0xFFF1F8E9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFE8F5E8);
  
  // Text colors
  static const Color textPrimary = Color(0xFF1B5E20);
  static const Color textSecondary = Color(0xFF388E3C);
  static const Color textLight = Color(0xFF757575);
  
  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE57373);
  
  // Eco gradients
  static const LinearGradient ecoGradient = LinearGradient(
    colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient leafGradient = LinearGradient(
    colors: [Color(0xFF66BB6A), Color(0xFF81C784)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}