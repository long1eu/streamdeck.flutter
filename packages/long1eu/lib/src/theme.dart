import 'package:flutter/material.dart';

/// A global Material 3 theme inspired by the M3 Plant Care color palette.
/// Features a premium light cream-sage background, deep sage and terracotta accents,
/// clean dark text, and highly-legible rounded capsule containers.
final ThemeData minimalistTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFF3F5F2), // Premium sage-tinted light cream
  primaryColor: const Color(0xFF4A6855), // Deep Sage
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF4A6855), // Deep Sage
    secondary: Color(0xFF8C4F2B), // Terracotta Brown
    tertiary: Color(0xFF96B29C), // Soft Mint
    surface: Color(0xFFF3F5F2),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Color(0xFF1B2C21), // Deep Forest Green/Black text
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w300,
      color: Color(0xFF1B2C21),
      height: 1.0,
      letterSpacing: 0.5,
    ),
    displayMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      color: Color(0xFF4A6855),
      letterSpacing: 0.8,
    ),
    titleMedium: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: Color(0xFF536A5B),
      letterSpacing: 2.0,
    ),
    bodyMedium: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w400,
      color: Color(0xFF536A5B),
      letterSpacing: 0.8,
    ),
  ),
);

/// A premium dark theme inspired by the M3 Plant Care color palette.
/// Features a dark charcoal-sage background, soft sage mint and terracotta peach accents.
final ThemeData minimalistDarkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF131E18), // Deep forest charcoal-sage black
  primaryColor: const Color(0xFF8EB59B), // Soft sage mint green (high readability on dark)
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF8EB59B),
    secondary: Color(0xFFDCA183), // Soft terracotta peach
    tertiary: Color(0xFF32483B), // Dark Sage container fill
    surface: Color(0xFF1A261F), // Dark charcoal-sage surface
    onPrimary: Color(0xFF131E18),
    onSecondary: Color(0xFF131E18),
    onSurface: Color(0xFFE4EDE7), // Off-white sage cream text
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      color: Color(0xFFE4EDE7),
      height: 1.0,
      letterSpacing: 0.5,
    ),
    displayMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: Color(0xFF8EB59B),
      letterSpacing: 0.8,
    ),
    titleMedium: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: Color(0xFF819E8C),
      letterSpacing: 2.0,
    ),
    bodyMedium: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w400,
      color: Color(0xFF819E8C),
      letterSpacing: 0.8,
    ),
  ),
);

/// A premium Cupertino light theme.
/// Clean light grey iOS system background with dynamic blue system primary accent.
final ThemeData cupertinoTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFF2F2F7), // iOS Grouped Background
  primaryColor: const Color(0xFF007AFF), // iOS System Blue
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF007AFF), // System Blue
    secondary: Color(0xFFFF9500), // System Orange
    tertiary: Color(0xFFE5E5EA), // System Gray 6 (Containers)
    surface: Color(0xFFFFFFFF), // White Card Surface
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Color(0xFF000000), // iOS System Black text
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w300,
      color: Color(0xFF000000),
      height: 1.0,
      letterSpacing: 0.5,
    ),
    displayMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      color: Color(0xFF007AFF),
      letterSpacing: 0.8,
    ),
    titleMedium: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: Color(0xFF8E8E93), // iOS System Gray
      letterSpacing: 2.0,
    ),
    bodyMedium: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w400,
      color: Color(0xFF8E8E93),
      letterSpacing: 0.8,
    ),
  ),
);

/// A premium Cupertino dark theme adapted to the Stream Deck hardware.
/// Uses a true black background (#000000) that merges seamlessly with the physical bezels
/// for an "infinity screen" effect, combined with bright iOS system accents and translucent cards.
final ThemeData cupertinoDarkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF000000), // iOS System True Black
  primaryColor: const Color(0xFF0A84FF), // iOS Dark Mode System Blue
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF0A84FF), // System Blue
    secondary: Color(0xFFFF9F0A), // System Orange
    tertiary: Color(0xFF1C1C1E), // System Gray 6 (Translucent Containers)
    surface: Color(0xFF1C1C1E), // Dark Card Surface
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Color(0xFFFFFFFF), // iOS System White text
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      color: Color(0xFFFFFFFF),
      height: 1.0,
      letterSpacing: 0.5,
    ),
    displayMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: Color(0xFF0A84FF),
      letterSpacing: 0.8,
    ),
    titleMedium: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: Color(0xFF8E8E93), // iOS System Gray
      letterSpacing: 2.0,
    ),
    bodyMedium: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w400,
      color: Color(0xFF8E8E93),
      letterSpacing: 0.8,
    ),
  ),
);
