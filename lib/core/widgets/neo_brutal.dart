import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

/// Kumpulan helper gaya visual Neo-Brutalisme (border tegas, hard offset shadow, sudut tajam-rapi).
class NeoBrutal {
  NeoBrutal._();

  /// Dekorasi kartu standar Neo-Brutalisme dengan border solid dan hard drop shadow (blur = 0).
  static BoxDecoration cardDecoration(
    BuildContext context, {
    Color? color,
    Color? borderColor,
    double radius = AppConstants.cardBorderRadius,
    double borderWidth = AppConstants.borderWidth,
    Offset shadowOffset = const Offset(3, 3),
    bool withShadow = true,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolvedBg =
        color ?? (isDark ? AppColors.darkCard : AppColors.lightCard);
    final resolvedBorder = borderColor ?? AppColors.borderFor(isDark);
    final shadowColor = AppColors.shadowFor(isDark);

    return BoxDecoration(
      color: resolvedBg,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: resolvedBorder, width: borderWidth),
      boxShadow: withShadow
          ? [
              BoxShadow(
                color: shadowColor,
                offset: shadowOffset,
                blurRadius: 0,
              ),
            ]
          : null,
    );
  }

  /// Dekorasi elemen kompak seperti badge, chip, dan tombol kecil.
  static BoxDecoration pillDecoration(
    BuildContext context, {
    Color? color,
    Color? borderColor,
    double radius = AppConstants.chipBorderRadius,
    double borderWidth = 1.5,
    Offset shadowOffset = const Offset(2, 2),
    bool withShadow = true,
  }) {
    return cardDecoration(
      context,
      color: color,
      borderColor: borderColor,
      radius: radius,
      borderWidth: borderWidth,
      shadowOffset: shadowOffset,
      withShadow: withShadow,
    );
  }

  /// Dekorasi kontainer dalam tanpa bayangan (misal blok ringkasan di dalam kartu).
  static BoxDecoration insetDecoration(
    BuildContext context, {
    Color? color,
    Color? borderColor,
    double radius = 8.0,
    double borderWidth = 1.3,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      color: color ?? (isDark ? AppColors.darkCardAlt : AppColors.lightCardAlt),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: borderColor ?? AppColors.borderFor(isDark),
        width: borderWidth,
      ),
    );
  }

  /// Shape untuk Dialog / AlertDialog bergaya Neo-Brutalisme.
  static RoundedRectangleBorder dialogShape(bool isDark) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(
        color: isDark ? AppColors.darkStrongBorder : AppColors.inkBlack,
        width: 2.0,
      ),
    );
  }

  /// Shape untuk BottomSheet bergaya Neo-Brutalisme.
  static RoundedRectangleBorder sheetShape(bool isDark) {
    return RoundedRectangleBorder(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      side: BorderSide(
        color: isDark ? AppColors.darkStrongBorder : AppColors.inkBlack,
        width: 2.0,
      ),
    );
  }
}

/// Latar belakang kertas berpola dot-grid seperti referensi dashboard Neo-Brutalisme.
class DotGridBackground extends StatelessWidget {
  final Widget child;
  final double spacing;
  final double dotSize;

  const DotGridBackground({
    super.key,
    required this.child,
    this.spacing = 18.0,
    this.dotSize = 1.8,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? AppColors.darkBackground : AppColors.lightBackground;
    final dotColor = isDark ? AppColors.darkDotGrid : AppColors.lightDotGrid;

    return ColoredBox(
      color: bgColor,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _DotGridPainter(
            dotColor: dotColor,
            spacing: spacing,
            dotSize: dotSize,
          ),
          child: child,
        ),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  final Color dotColor;
  final double spacing;
  final double dotSize;

  const _DotGridPainter({
    required this.dotColor,
    required this.spacing,
    required this.dotSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    final paint = Paint()
      ..color = dotColor
      ..strokeWidth = dotSize
      ..strokeCap = StrokeCap.round;

    final points = <Offset>[];
    for (double y = spacing / 2; y < size.height; y += spacing) {
      for (double x = spacing / 2; x < size.width; x += spacing) {
        points.add(Offset(x, y));
      }
    }

    canvas.drawPoints(PointMode.points, points, paint);
  }

  @override
  bool shouldRepaint(covariant _DotGridPainter oldDelegate) {
    return oldDelegate.dotColor != dotColor ||
        oldDelegate.spacing != spacing ||
        oldDelegate.dotSize != dotSize;
  }
}

/// Label judul seksi bergaya dashboard teknis (uppercase dengan spasi huruf tegas).
class BrutalSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const BrutalSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.9,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.lightTextPrimary,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Kotak ikon kotak-membulat dengan border hitam tegas (seperti logo badge pada referensi).
class BrutalIconBox extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color? iconColor;
  final double size;
  final double iconSize;
  final bool withShadow;

  const BrutalIconBox({
    super.key,
    required this.icon,
    required this.color,
    this.iconColor,
    this.size = 42,
    this.iconSize = 20,
    this.withShadow = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolvedIconColor = iconColor ?? AppColors.contrastText(color);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppConstants.chipBorderRadius),
        border: Border.all(
          color: isDark ? AppColors.darkStrongBorder : AppColors.inkBlack,
          width: 1.5,
        ),
        boxShadow: withShadow
            ? [
                BoxShadow(
                  color: AppColors.shadowFor(isDark),
                  offset: const Offset(2, 2),
                  blurRadius: 0,
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: resolvedIconColor, size: iconSize),
    );
  }
}

/// Progress bar bergaya Neo-Brutalisme dengan frame border solid & isian berwarna tajam.
class BrutalProgressBar extends StatelessWidget {
  final double value;
  final Color fillColor;
  final double height;

  const BrutalProgressBar({
    super.key,
    required this.value,
    required this.fillColor,
    this.height = 12,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final clamped = value.clamp(0.0, 1.0);

    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCardAlt : AppColors.lightCardAlt,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: AppColors.borderFor(isDark),
          width: 1.4,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4.5),
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: clamped,
            child: Container(
              decoration: BoxDecoration(
                color: fillColor,
                border: clamped > 0 && clamped < 1
                    ? Border(
                        right: BorderSide(
                          color: AppColors.borderFor(isDark),
                          width: 1.2,
                        ),
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
