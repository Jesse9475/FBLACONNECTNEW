import 'package:flutter/material.dart';
import 'colors.dart';

abstract class FBLATextStyles {
  static const TextStyle h1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textPrimary,
  );

  static const TextStyle bodyLg = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: FBLAColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: FBLAColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle bodySm = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.normal,
    color: FBLAColors.textPrimary,
  );

  static const TextStyle bodySmBold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: FBLAColors.textSecondary,
  );

  static const TextStyle captionBold = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textSecondary,
  );

  static const TextStyle label = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    color: FBLAColors.textTertiary,
  );

  static const TextStyle labelBold = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textTertiary,
  );

  static const TextStyle micro = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.normal,
    color: FBLAColors.textTertiary,
  );

  static const TextStyle microBold = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.bold,
    color: FBLAColors.textTertiary,
    letterSpacing: 0.5,
  );

  static const TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}
