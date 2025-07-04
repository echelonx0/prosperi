// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Dark Crypto Color Palette
  static const Color primaryColor = Color(0xFF1A1D2E); // Deep Dark Blue
  static const Color secondaryColor = Color(0xFF16213E); // Darker Blue
  static const Color accentColor = Color(0xFF0F3460); // Navy Blue
  static const Color highlightColor = Color(0xFF533483); // Deep Purple

  // Crypto-inspired colors
  static const Color bitcoinOrange = Color(0xFFF7931A); // Bitcoin Orange
  static const Color ethereumBlue = Color(0xFF627EEA); // Ethereum Blue
  static const Color cryptoGreen = Color(0xFF00D4AA); // Success Green
  static const Color cryptoRed = Color(0xFFE53E3E); // Error Red
  static const Color cryptoGold = Color(0xFFFFD700); // Gold

  // Neutral colors
  static const Color blackColor = Color(0xFF0B0E1A); // Almost Black
  static const Color darkGrey = Color(0xFF1E2139); // Dark Grey
  static const Color mediumGrey = Color(0xFF252945); // Medium Grey
  static const Color lightGrey = Color(0xFF6B7280); // Light Grey
  static const Color whiteColor = Color(0xFFFFFFFF); // Pure White
  static const Color cardColor = Color(0xFF1F2334); // Card Background

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cryptoGradient = LinearGradient(
    colors: [bitcoinOrange, cryptoGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient ethereumGradient = LinearGradient(
    colors: [ethereumBlue, highlightColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient prosperGradient = LinearGradient(
    colors: [cryptoGreen, ethereumBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [blackColor, primaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Styles
  static const TextStyle headerStyle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: whiteColor,
    fontFamily: 'Inter',
    letterSpacing: -0.5,
  );

  static const TextStyle subHeaderStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: whiteColor,
    fontFamily: 'Inter',
  );

  static const TextStyle titleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: whiteColor,
    fontFamily: 'Inter',
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: whiteColor,
    fontFamily: 'Inter',
    height: 1.5,
  );

  static const TextStyle captionStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: lightGrey,
    fontFamily: 'Inter',
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: whiteColor,
    fontFamily: 'Inter',
    letterSpacing: 0.5,
  );

  static const TextStyle linkTextStyle = TextStyle(
    color: cryptoGreen,
    fontWeight: FontWeight.w600,
    fontFamily: 'Inter',
    decoration: TextDecoration.underline,
  );

  // Monospace for addresses and numbers
  static const TextStyle monoStyle = TextStyle(
    fontFamily: 'SpaceMono',
    fontSize: 14,
    color: lightGrey,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle cryptoAmountStyle = TextStyle(
    fontFamily: 'SpaceMono',
    fontSize: 24,
    color: cryptoGreen,
    fontWeight: FontWeight.bold,
  );

  // Input Decoration
  static InputDecoration inputDecoration(
    String label, {
    IconData? prefixIcon,
    Widget? suffixIcon,
    String? hintText,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      hintStyle: const TextStyle(color: lightGrey),
      labelStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        color: lightGrey,
        fontFamily: 'Inter',
      ),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, color: lightGrey, size: 20)
          : null,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: mediumGrey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: mediumGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(width: 2.0, color: cryptoGreen),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: cryptoRed),
      ),
      filled: true,
      fillColor: cardColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  // Button Themes
  static ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: cryptoGreen,
      foregroundColor: blackColor,
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      textStyle: buttonTextStyle,
    ),
  );

  static OutlinedButtonThemeData outlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: cryptoGreen,
      side: const BorderSide(color: cryptoGreen, width: 2),
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      textStyle: buttonTextStyle,
    ),
  );

  static TextButtonThemeData textButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: cryptoGreen,
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
      textStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: 'Inter',
      ),
    ),
  );

  // Card Theme
  static CardThemeData cardTheme = CardThemeData(
    color: cardColor,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: mediumGrey.withOpacity(0.2)),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  );

  // App Bar Theme
  static AppBarTheme appBarTheme = const AppBarTheme(
    backgroundColor: primaryColor,
    foregroundColor: whiteColor,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: whiteColor,
      fontFamily: 'Inter',
    ),
    iconTheme: IconThemeData(color: whiteColor),
  );

  // Bottom Navigation Theme
  static BottomNavigationBarThemeData bottomNavTheme =
      const BottomNavigationBarThemeData(
        backgroundColor: cardColor,
        selectedItemColor: cryptoGreen,
        unselectedItemColor: lightGrey,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      );

  // Chip Theme
  static ChipThemeData chipTheme = const ChipThemeData(
    backgroundColor: mediumGrey,
    disabledColor: lightGrey,
    selectedColor: cryptoGreen,
    secondarySelectedColor: cryptoGreen,
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    labelStyle: TextStyle(
      color: whiteColor,
      fontFamily: 'Inter',
      fontWeight: FontWeight.w500,
    ),
    secondaryLabelStyle: TextStyle(
      color: blackColor,
      fontFamily: 'Inter',
      fontWeight: FontWeight.w500,
    ),
    brightness: Brightness.dark,
  );

  // Complete Theme Data
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      colorScheme: const ColorScheme.dark(
        primary: cryptoGreen,
        secondary: ethereumBlue,
        surface: cardColor,
        background: blackColor,
        error: cryptoRed,
        onPrimary: blackColor,
        onSecondary: whiteColor,
        onSurface: whiteColor,
        onBackground: whiteColor,
        onError: whiteColor,
      ),
      scaffoldBackgroundColor: blackColor,
      fontFamily: 'Inter',

      // Component Themes
      elevatedButtonTheme: elevatedButtonTheme,
      outlinedButtonTheme: outlinedButtonTheme,
      textButtonTheme: textButtonTheme,
      cardTheme: cardTheme,
      appBarTheme: appBarTheme,
      bottomNavigationBarTheme: bottomNavTheme,
      chipTheme: chipTheme,

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: mediumGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: mediumGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(width: 2.0, color: cryptoGreen),
        ),
        filled: true,
        fillColor: cardColor,
        labelStyle: const TextStyle(color: lightGrey),
        hintStyle: const TextStyle(color: lightGrey),
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: titleStyle,
        contentTextStyle: bodyStyle,
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(color: mediumGrey, thickness: 1),

      // Icon Theme
      iconTheme: const IconThemeData(color: lightGrey, size: 24),

      // Text Theme
      textTheme: const TextTheme(
        displayLarge: headerStyle,
        displayMedium: subHeaderStyle,
        headlineLarge: titleStyle,
        bodyLarge: bodyStyle,
        bodyMedium: captionStyle,
        labelLarge: buttonTextStyle,
      ),
    );
  }

  // Utility Methods
  static Future<void> showErrorDialog(
    BuildContext context,
    String errorMessage, {
    String title = 'Error',
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: Text(title, style: titleStyle.copyWith(color: cryptoRed)),
          content: SingleChildScrollView(
            child: Text(errorMessage, style: bodyStyle),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  static Future<void> showSuccessDialog(
    BuildContext context,
    String message, {
    String title = 'Success',
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: Text(title, style: titleStyle.copyWith(color: cryptoGreen)),
          content: SingleChildScrollView(
            child: Text(message, style: bodyStyle),
          ),
          actions: <Widget>[
            ElevatedButton(
              child: const Text('Great!'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  static void showSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: bodyStyle.copyWith(color: isError ? whiteColor : blackColor),
        ),
        backgroundColor: isError ? cryptoRed : cryptoGreen,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  // Status Colors for different crypto operations
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'completed':
      case 'success':
        return cryptoGreen;
      case 'pending':
      case 'processing':
        return cryptoGold;
      case 'failed':
      case 'error':
      case 'cancelled':
        return cryptoRed;
      case 'bitcoin':
        return bitcoinOrange;
      case 'ethereum':
        return ethereumBlue;
      default:
        return lightGrey;
    }
  }

  // Crypto-specific gradients
  static LinearGradient getCryptoGradient(String crypto) {
    switch (crypto.toLowerCase()) {
      case 'bitcoin':
      case 'btc':
        return const LinearGradient(
          colors: [bitcoinOrange, cryptoGold],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'ethereum':
      case 'eth':
        return ethereumGradient;
      case 'pros':
      case 'prosperi':
        return prosperGradient;
      default:
        return primaryGradient;
    }
  }
}
