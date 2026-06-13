import 'package:flutter/material.dart';

class AppColors {
  // Prevent instantiation
  AppColors._();

  // Dark Theme Colors (Primary defaults)
  static const Color backgroundDark = Color(0xFF0F172A); // Slate 900
  static const Color surfaceDark = Color(0xFF1E293B); // Slate 800
  static const Color borderDark = Color(0xFF334155); // Slate 700
  static const Color textPrimaryDark = Color(0xFFF8FAFC); // Slate 50
  static const Color textSecondaryDark = Color(0xFF94A3B8); // Slate 400

  // Light Theme Colors
  static const Color backgroundLight = Color(0xFFF8FAFC); // Slate 50
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE2E8F0); // Slate 200
  static const Color textPrimaryLight = Color(0xFF0F172A); // Slate 900
  static const Color textSecondaryLight = Color(0xFF64748B); // Slate 500

  // Accent Colors
  static const Color primary = Color(0xFF6366F1); // Indigo 500
  static const Color accent = Color(0xFF0D9488); // Teal 600

  // Verification Status Colors (Mature, Harmonious)
  static const Color statusTrue = Color(0xFF10B981); // Emerald 500
  static const Color statusFalse = Color(0xFFEF4444); // Red 500
  static const Color statusMisleading = Color(0xFFF59E0B); // Amber 500
  static const Color statusUnverified = Color(0xFF64748B); // Slate 500

  // Returns matching color for each status
  static Color getStatusColor(String? status) {
    if (status == null) return statusUnverified;
    switch (status.trim().toLowerCase()) {
      case 'true':
        return statusTrue;
      case 'false':
        return statusFalse;
      case 'misleading':
        return statusMisleading;
      case 'unverified':
      default:
        return statusUnverified;
    }
  }
}
