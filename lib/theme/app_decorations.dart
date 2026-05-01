import 'package:flutter/material.dart';
import 'app_theme.dart';

class AppDecorations {
  static BoxDecoration get glassMorphism => AppColors.isMinimalTheme 
      ? BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surfaceLight, width: 1.5),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        )
      : BoxDecoration(
          color: AppColors.surfaceCard.withOpacity(0.6),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.primaryLight.withOpacity(0.15), width: 1),
          boxShadow: [
            BoxShadow(color: AppColors.primary.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        );

  static BoxDecoration get glassCard => AppColors.isMinimalTheme
      ? BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surfaceLight, width: 1),
        )
      : BoxDecoration(
          color: AppColors.surfaceCard.withOpacity(0.4),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
        );

  static BoxDecoration gradientCard(LinearGradient gradient) => AppColors.isMinimalTheme
      ? BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surfaceLight, width: 1.5),
        )
      : BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: gradient.colors.first.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        );

  static BoxDecoration get bottomNavBar => AppColors.isMinimalTheme
      ? BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.surfaceLight, width: 1)),
        )
      : BoxDecoration(
          color: AppColors.surface.withOpacity(0.95),
          border: Border(top: BorderSide(color: AppColors.primaryLight.withOpacity(0.1), width: 1)),
        );
}
