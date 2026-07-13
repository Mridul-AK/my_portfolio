import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Emerald / Teal theme — mirrors the approved HTML prototype.
class AppColors {
  static const bg = Color(0xFF080B16);
  static const bg2 = Color(0xFF0C1122);
  static const card = Color(0x09FFFFFF); // white @ ~3.5%
  static const cardHover = Color(0x0DFFFFFF); // white @ ~5%
  static const border = Color(0x17FFFFFF); // white @ ~9%
  static const border2 = Color(0x24FFFFFF); // white @ ~14%
  static const text = Color(0xFFEAF0FB);
  static const muted = Color(0xFF94A1C0);
  static const faint = Color(0xFF6B7799);

  static const accent = Color(0xFF10D9A3);
  static const accent2 = Color(0xFF06B6D4);
  static const accent3 = Color(0xFF6366F1);
  static const chipText = Color(0xFF7FF0D4);
  static const chipBg = Color(0x1A10D9A3); // accent @ 10%
  static const chipBorder = Color(0x3810D9A3); // accent @ 22%
}

const kGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [AppColors.accent, AppColors.accent2, AppColors.accent3],
  stops: [0.0, 0.45, 1.0],
);

/// Breakpoints
bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < 840;
bool isCompact(BuildContext c) => MediaQuery.of(c).size.width < 520;
double contentWidth(BuildContext c) =>
    MediaQuery.of(c).size.width.clamp(0, 1140).toDouble();

class AppText {
  static TextStyle sora(
    double size, {
    FontWeight w = FontWeight.w800,
    Color color = AppColors.text,
    double? height,
    double spacing = -0.5,
  }) =>
      GoogleFonts.sora(
        fontSize: size,
        fontWeight: w,
        color: color,
        height: height,
        letterSpacing: spacing,
      );

  static TextStyle inter(
    double size, {
    FontWeight w = FontWeight.w400,
    Color color = AppColors.text,
    double? height,
    double spacing = 0,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: w,
        color: color,
        height: height,
        letterSpacing: spacing,
      );
}
