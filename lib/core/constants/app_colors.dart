import 'package:flutter/material.dart';

/// App Colors based on TaibaMart.com color scheme
class AppColors {
  AppColors._();

  // ============== Primary Colors ==============
  static const Color primary = Color(0xFFCC0000); // Main Green
  static const Color primaryDark = Color(0xFF990000);
  static const Color primaryLight = Color(0xFFFF4D4D);
  static const Color primaryExtraLight = Color(0xFFE8F5E9);

  // ============== Secondary Colors ==============
  static const Color secondary = Color(0xFFFF6B00); // Orange
  static const Color secondaryDark = Color(0xFFE55D00);
  static const Color secondaryLight = Color(0xFFFF8533);

  // ============== Accent Colors ==============
  static const Color accent = Color(0xFFFFD700); // Gold/Yellow
  static const Color accentLight = Color(0xFFFFF3CD);

  // ============== Background Colors ==============
  static const Color background = Color(0xFFF5F5F5);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color backgroundGrey = Color(0xFFF8F9FA);
  static const Color scaffoldBackground = Color(0xFFFAFAFA);

  // ============== Surface Colors ==============
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F0F0);

  // ============== Text Colors ==============
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFFFFFFFF);

  // ============== Border Colors ==============
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFF0F0F0);
  static const Color borderDark = Color(0xFFBDBDBD);
  static const Color divider = Color(0xFFEEEEEE);

  // ============== Status Colors ==============
  static const Color success = Color(0xFFCC0000);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color error = Color(0xFFE53935);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFFE3F2FD);

  // ============== Cart & Wishlist ==============
  static const Color cartBadge = Color(0xFFE53935);
  static const Color wishlistHeart = Color(0xFFE53935);
  static const Color addToCart = Color(0xFFCC0000);

  // ============== Rating Colors ==============
  static const Color ratingStar = Color(0xFFFFB800);
  static const Color ratingStarEmpty = Color(0xFFE0E0E0);

  // ============== Price Colors ==============
  static const Color price = Color(0xFFCC0000);
  static const Color priceOld = Color(0xFF999999);
  static const Color discount = Color(0xFFE53935);
  static const Color discountBadge = Color(0xFFE53935);

  // ============== AppBar & NavBar ==============
  static const Color appBarBackground = Color(0xFFFFFFFF);
  static const Color appBarIcon = Color(0xFF1A1A1A);
  static const Color navBarBackground = Color(0xFFFFFFFF);
  static const Color navBarSelected = Color(0xFFCC0000);
  static const Color navBarUnselected = Color(0xFF999999);

  // ============== Search Bar ==============
  static const Color searchBarBackground = Color(0xFFF5F5F5);
  static const Color searchBarBorder = Color(0xFFE0E0E0);
  static const Color searchBarIcon = Color(0xFF666666);
  static const Color searchBarHint = Color(0xFF999999);

  // ============== Drawer ==============
  static const Color drawerBackground = Color(0xFFFFFFFF);
  static const Color drawerHeader = Color(0xFFCC0000);

  // ============== Shadow Colors ==============
  static const Color shadow = Color(0x1A000000);
  static const Color shadowLight = Color(0x0D000000);
  static const Color shadowDark = Color(0x33000000);

  // ============== Overlay Colors ==============
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);

  // ============== Gradient Colors ==============
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryDark],
  );

  static const LinearGradient appBarGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, primaryDark],
  );

  // ============== Shimmer Colors ==============
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // ============== Dark Theme Colors ==============
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2C2C2C);
  static const Color darkText = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB3B3B3);
}