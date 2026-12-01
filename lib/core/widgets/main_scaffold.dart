import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';
import 'neo_brutal.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/riwayat')) return 1;
    if (location.startsWith('/statistik')) return 2;
    if (location.startsWith('/dompet')) return 3;
    return 0; // Beranda
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/beranda');
        break;
      case 1:
        context.go('/riwayat');
        break;
      case 2:
        context.go('/statistik');
        break;
      case 3:
        context.go('/dompet');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedIndex = _calculateSelectedIndex(context);
    final navBgColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final borderColor = AppColors.borderFor(isDark);

    final primaryColor = Theme.of(context).primaryColor;
    final onPrimaryColor = AppColors.contrastText(primaryColor);

    return DotGridBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: child,
        floatingActionButton: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDark ? AppColors.darkStrongBorder : AppColors.inkBlack,
              width: 2.0,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowFor(isDark),
                offset: const Offset(3, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => context.push('/tambah-transaksi'),
              borderRadius: BorderRadius.circular(12),
              child: Icon(Icons.add_rounded, size: 30, color: onPrimaryColor),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: navBgColor,
            border: Border(
              top: BorderSide(color: borderColor, width: 1.8),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 66,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      context: context,
                      index: 0,
                      selectedIndex: selectedIndex,
                      icon: Icons.home_rounded,
                      label: 'Beranda',
                    ),
                    _buildNavItem(
                      context: context,
                      index: 1,
                      selectedIndex: selectedIndex,
                      icon: Icons.receipt_long_rounded,
                      label: 'Riwayat',
                    ),
                    const SizedBox(width: 56), // Spasi untuk tombol '+' di tengah
                    _buildNavItem(
                      context: context,
                      index: 2,
                      selectedIndex: selectedIndex,
                      icon: Icons.bar_chart_rounded,
                      label: 'Statistik',
                    ),
                    _buildNavItem(
                      context: context,
                      index: 3,
                      selectedIndex: selectedIndex,
                      icon: Icons.account_balance_wallet_rounded,
                      label: 'Duit',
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

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required int selectedIndex,
    required IconData icon,
    required String label,
  }) {
    final isSelected = index == selectedIndex;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final activeBg = isDark ? AppColors.primary : AppColors.inkBlack;
    final activeFg = isDark ? AppColors.inkBlack : Colors.white;
    final unselectedColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return InkWell(
      onTap: () => _onItemTapped(index, context),
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 11.0, vertical: 6.0),
        decoration: isSelected
            ? BoxDecoration(
                color: activeBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDark ? AppColors.darkStrongBorder : AppColors.inkBlack,
                  width: 1.4,
                ),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? activeFg : unselectedColor, size: 20),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? activeFg : unselectedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
