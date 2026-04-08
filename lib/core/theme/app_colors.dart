import 'package:flutter/material.dart';

abstract class AppColors {
  // ── Brand ──────────────────────────────────────────────────────────────────
  static const primary = Color(0xFF9F83D8);
  static const primaryLight = Color(0xFFEDE0F8);

  static const dark = Color(0xFF2C2A3B);
  static const muted = Color(0xFF7A728F);
  static const white = Color(0xFFFFFFFF);

  // ── Semantic ───────────────────────────────────────────────────────────────
  static const screenBg = Color(0xFFF4EEFB);
  static const cardLight = Color(0xFFFFFFFF); // White cards
  static const appBarBg = Color(0xFFFFFFFF); // White app bar

  // ── Buttons ────────────────────────────────────────────────────────────────
  static const buttonBg = primary;
  static const buttonFg = white;
  static const outlineBorder = primary;
  static const outlineFg = primary;

  // ── Legacy aliases (kept so nothing breaks) ────────────────────────────────
  static const lime = primary;
  static const limeLight = primaryLight;
  static const splash = Color(0xFF121212);
  static const buttonPrimary = buttonBg;
  static const buttonText = buttonFg;
}
