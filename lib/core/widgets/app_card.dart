import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

/// Kartu standar bergaya Neo-Brutalisme:
/// border hitam solid + bayangan geser keras (hard offset shadow) tanpa blur.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? color;
  final double? width;
  final double? height;
  final Border? border;
  final double borderRadius;
  final Offset shadowOffset;
  final bool withShadow;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16.0),
    this.margin,
    this.onTap,
    this.color,
    this.width,
    this.height,
    this.border,
    this.borderRadius = AppConstants.cardBorderRadius,
    this.shadowOffset = const Offset(3, 3),
    this.withShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor =
        color ?? (isDark ? AppColors.darkCard : AppColors.lightCard);
    final borderColor = AppColors.borderFor(isDark);
    final shadowColor = AppColors.shadowFor(isDark);

    return Container(
      margin: margin,
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border:
            border ??
            Border.all(color: borderColor, width: AppConstants.borderWidth),
        boxShadow: withShadow
            ? [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 0,
                  offset: shadowOffset,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
