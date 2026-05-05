// lib/utils/responsive_utils.dart
//
// Universal fix for "Right overflowed" errors.
// Use these helpers everywhere instead of raw Text / Row.
//
// KEY RULES:
//  1. Never put a Text with long content directly inside a Row without Flexible/Expanded.
//  2. Never use letterSpacing on unbounded text.
//  3. Always set overflow + softWrap on Text that lives in a constrained width.
//  4. Use AppResponsive.sp() for font sizes so they scale with screen width.

import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// 1. SCREEN-AWARE SIZE HELPERS
// ─────────────────────────────────────────────

class AppResponsive {
  AppResponsive._();

  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;

  /// Call once inside the root widget's build method.
  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
  }

  // ── Width % helpers ──────────────────────────────
  /// Returns [percent]% of screen width (0–100).
  static double wp(double percent) => screenWidth * percent / 100;

  /// Returns [percent]% of screen height (0–100).
  static double hp(double percent) => screenHeight * percent / 100;

  // ── Responsive font size ──────────────────────────
  /// Scales [size] relative to a 390-pt baseline (iPhone 14 logical width).
  /// Clamps between [min] and [max] so it never looks absurd.
  static double sp(double size, {double min = 10, double max = 36}) {
    const double baseWidth = 390.0;
    final scaled = size * (screenWidth / baseWidth);
    return scaled.clamp(min, max);
  }

  // ── Responsive padding ────────────────────────────
  /// Returns a horizontal padding that scales with screen width.
  static EdgeInsets symmetricH(double h) =>
      EdgeInsets.symmetric(horizontal: wp(h));

  // ── Breakpoints ────────────────────────────────────
  static bool get isSmallPhone => screenWidth < 360;
  static bool get isPhone => screenWidth < 600;
  static bool get isTablet => screenWidth >= 600;
}

// ─────────────────────────────────────────────
// 2. SAFE TEXT WIDGET
//    Drop-in replacement for Text when overflow is a risk.
// ─────────────────────────────────────────────

class SafeText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow overflow;
  final bool softWrap;

  const SafeText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
    this.softWrap = true,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
    );
  }
}

// ─────────────────────────────────────────────
// 3. SAFE SPACED TEXT
//    Replaces the pattern: name.toUpperCase().split('').join(' ')
//    which creates unbounded text with manual letter-spacing.
// ─────────────────────────────────────────────

class SpacedText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final double letterSpacing;
  final int? maxLines;

  const SpacedText(
    this.text, {
    super.key,
    this.style,
    this.textAlign = TextAlign.center,
    this.letterSpacing = 2,
    this.maxLines = 2,
  });

  @override
  Widget build(BuildContext context) {
    final base = style ?? const TextStyle();
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      softWrap: true,
      style: base.copyWith(letterSpacing: letterSpacing),
    );
  }
}

// ─────────────────────────────────────────────
// 4. RESPONSIVE ROW TITLE
//    A Row with [left icon | flexible center title | right icon]
//    that CANNOT overflow, regardless of title length.
// ─────────────────────────────────────────────

class ResponsiveTitleBar extends StatelessWidget {
  final Widget? leading;
  final String title;
  final Widget? trailing;
  final TextStyle? titleStyle;

  const ResponsiveTitleBar({
    super.key,
    this.leading,
    required this.title,
    this.trailing,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    final defaultStyle = TextStyle(
      fontFamily: 'Poppins',
      fontSize: AppResponsive.sp(18, min: 13, max: 22),
      fontWeight: FontWeight.bold,
      color: const Color(0xFF006D77),
      letterSpacing: 1.5,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Leading slot — fixed size
        SizedBox(width: 48, child: leading ?? const SizedBox()),

        // Title — expands but never overflows
        Expanded(
          child: SafeText(
            title,
            style: titleStyle ?? defaultStyle,
            textAlign: TextAlign.center,
            maxLines: 1,
          ),
        ),

        // Trailing slot — fixed size
        SizedBox(width: 48, child: trailing ?? const SizedBox()),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 5. OVERFLOW-SAFE CARD INFO ROW
//    Used in site cards: [icon | label] on left, [icon | value] on right
// ─────────────────────────────────────────────

class CardInfoRow extends StatelessWidget {
  final List<CardInfoItem> items;

  const CardInfoRow({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items
          .map((item) => Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, color: item.iconColor, size: 18),
                    const SizedBox(width: 4),
                    Flexible(
                      child: SafeText(
                        item.label,
                        style: item.labelStyle,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class CardInfoItem {
  final IconData icon;
  final Color iconColor;
  final String label;
  final TextStyle? labelStyle;

  const CardInfoItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    this.labelStyle,
  });
}

// ─────────────────────────────────────────────
// 6. OVERFLOW-SAFE APP HEADER NAME ROW
// ─────────────────────────────────────────────

class SafeHeaderGreeting extends StatelessWidget {
  final String displayName;
  final String pointsLabel;
  final CrossAxisAlignment crossAxisAlignment;

  const SafeHeaderGreeting({
    super.key,
    required this.displayName,
    this.pointsLabel = "100 points",
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        SafeText(
          "Hi, $displayName",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppResponsive.sp(24, min: 16, max: 28),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          maxLines: 1,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars, color: Colors.yellow, size: 18),
            const SizedBox(width: 4),
            SafeText(
              pointsLabel,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppResponsive.sp(13, min: 10, max: 15),
                color: Colors.white,
              ),
              maxLines: 1,
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 7. BuildContext EXTENSIONS (convenience)
// ─────────────────────────────────────────────

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Responsive font size relative to 390pt baseline.
  double rsp(double size, {double min = 10, double max = 36}) {
    const double baseWidth = 390.0;
    return (size * (screenWidth / baseWidth)).clamp(min, max);
  }

  /// Width as % of screen.
  double wp(double percent) => screenWidth * percent / 100;

  /// Height as % of screen.
  double hp(double percent) => screenHeight * percent / 100;

  bool get isSmallPhone => screenWidth < 360;
  bool get isTablet => screenWidth >= 600;
}
