import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';
import '../routes/app_router.dart';
import 'neo_brutal.dart';
import 'primary_button.dart';

/// Layar penampil error global ramah pengguna untuk menggantikan layar merah error bawaan Flutter.
class GlobalErrorView extends StatelessWidget {
  final FlutterErrorDetails? details;
  final VoidCallback? onRetry;

  const GlobalErrorView({
    super.key,
    this.details,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DotGridBackground(
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: NeoBrutal.cardDecoration(
                  context,
                  shadowOffset: const Offset(4, 4),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Ikon Terjadi Kendala
                    const BrutalIconBox(
                      icon: Icons.error_outline_rounded,
                      color: AppColors.primary,
                      iconColor: AppColors.inkBlack,
                      size: 72,
                      iconSize: 38,
                      withShadow: true,
                    ),
                    const SizedBox(height: 22),

                    // Teks "Terjadi kendala"
                    Text(
                      'Terjadi kendala',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Penjelasan Ramah
                    Text(
                      'Aplikasi mengalami kendala teknis sementara.\nTenang, catatan keuanganmu tetap aman tersimpan.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        height: 1.5,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Tombol "Coba lagi"
                    PrimaryButton(
                      text: 'Coba lagi',
                      icon: Icons.refresh_rounded,
                      height: 48,
                      onPressed: () {
                        if (onRetry != null) {
                          onRetry!();
                        } else {
                          try {
                            appRouter.go('/beranda');
                          } catch (_) {}
                        }
                      },
                    ),
                    const SizedBox(height: 12),

                    // Tombol "Kembali ke Beranda"
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor:
                              isDark ? Colors.white : AppColors.inkBlack,
                          side: BorderSide(
                            color: AppColors.borderFor(isDark),
                            width: 1.6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(Icons.home_rounded, size: 20),
                        label: Text(
                          'Kembali ke Beranda',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        onPressed: () {
                          try {
                            appRouter.go('/beranda');
                          } catch (_) {}
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
