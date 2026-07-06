import 'package:flutter/material.dart';

/// Palet warna WebCraft Studio.
/// Diambil dari #MindfulPalettes No.237 oleh Alex Cristache — Gradient 05.
class AppColors {
  AppColors._();

  // Gradient 05 (utama - dark & elegant)
  static const Color primaryDark = Color(0xFF531745);
  static const Color primaryDeep = Color(0xFF150811);

  // Gradient 03/04 (aksen)
  static const Color secondary = Color(0xFF623B70);
  static const Color accent = Color(0xFFAAAAFF);

  // Gradient 01/02 (netral terang)
  static const Color surface = Color(0xFFFAF9F8);
  static const Color background = Color(0xFFF3EEF1);

  static const List<Color> primaryGradient = [primaryDark, primaryDeep];
  static const List<Color> secondaryGradient = [accent, secondary];

  static const Color statusPending = Color(0xFFE0A62B);
  static const Color statusInReview = Color(0xFF3B82C4);
  static const Color statusInProgress = Color(0xFF8B5CF6);
  static const Color statusCompleted = Color(0xFF2E7D32);

  static Color statusColor(String status) {
    switch (status) {
      case 'Pending':
        return statusPending;
      case 'In Review':
        return statusInReview;
      case 'In Progress':
        return statusInProgress;
      case 'Completed':
        return statusCompleted;
      default:
        return Colors.grey;
    }
  }
}
