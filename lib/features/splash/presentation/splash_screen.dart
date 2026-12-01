import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/providers/app_state_provider.dart';
import '../../../core/widgets/neo_brutal.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        _navigate();
      }
    });
  }

  void _navigate() {
    final prefs = ref.read(preferencesServiceProvider);
    final hasSeenOnboarding = prefs.hasSeenOnboarding;
    final isPinEnabled = prefs.isPinEnabled;

    if (!hasSeenOnboarding) {
      context.go('/panduan');
    } else if (isPinEnabled) {
      context.go('/kunci-pin');
    } else {
      context.go('/beranda');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DotGridBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 34),
            margin: const EdgeInsets.symmetric(horizontal: 28),
            decoration: NeoBrutal.cardDecoration(
              context,
              color: AppColors.primary,
              borderColor: AppColors.inkBlack,
              borderWidth: 2.2,
              shadowOffset: const Offset(5, 5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.inkBlack,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.inkBlack, width: 2),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(3, 3),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 52,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'MyDuitGweh',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppColors.inkBlack,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.inkBlack, width: 1.4),
                  ),
                  child: Text(
                    'Pencatat Keuangan Pribadi',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.inkBlack,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
