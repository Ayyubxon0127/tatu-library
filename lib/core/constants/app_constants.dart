import 'package:flutter/material.dart';

class AppConstants {
  // TATU Brand Colors
  static const Color primaryColor = Color(0xFF003366); // To'q ko'k
  static const Color secondaryColor = Color(0xFF0066CC);
  static const Color accentColor = Color(0xFF00AAFF);
  static const Color backgroundColor = Color(0xFFF5F7FA);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color greyColor = Color(0xFF9E9E9E);
  static const Color darkGreyColor = Color(0xFF424242);
  static const Color errorColor = Color(0xFFD32F2F);
  static const Color successColor = Color(0xFF4CAF50);
  
  // Text Colors
  static const Color textPrimaryColor = Color(0xFF212121);
  static const Color textSecondaryColor = Color(0xFF757575);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Shadow
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 15,
      offset: const Offset(0, 5),
    ),
  ];
  
  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: primaryColor.withOpacity(0.3),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
  
  // Border Radius
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 20.0;
  
  // Padding & Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  
  // Firebase Collections
  static const String booksCollection = 'books';
  static const String usersCollection = 'users';
  static const String borrowingsCollection = 'borrowings';
  
  // App Info
  static const String appName = 'TATU Kutubxonasi';
  static const String appVersion = '1.0.0';
}
