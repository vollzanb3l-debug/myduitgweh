import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_labels.dart';
import '../../../core/models/duit_type.dart';
import '../../../core/providers/app_state_provider.dart';
import '../../../core/widgets/widgets.dart';
import '../../../data/repositories/providers.dart';

class WalletsScreen extends ConsumerWidget {
  const WalletsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeDuit = ref.watch(activeDuitProvider);

    final dailyBalAsync = ref.watch(ledgerBalanceStreamProvider('daily'));
    final balanceBalAsync = ref.watch(ledgerBalanceStreamProvider('balance'));
    final savingBalAsync = ref.watch(ledgerBalanceStreamProvider('saving'));
    final goalsAsync = ref.watch(savingGoalsStreamProvider);

    final dailyTxAsync = ref.watch(transactionsByLedgerStreamProvider('daily'));
    final balanceTxAsync =
        ref.watch(transactionsByLedgerStreamProvider('balance'));
    final savingTxAsync =
        ref.watch(transactionsByLedgerStreamProvider('saving'));

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          AppLabels.tabDuit,
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w800,
            fontSize: 19,
          ),
        ),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(ledgerBalanceStreamProvider('daily'));
          ref.invalidate(ledgerBalanceStreamProvider('balance'));
          ref.invalidate(ledgerBalanceStreamProvider('saving'));
          ref.invalidate(savingGoalsStreamProvider);
          ref.invalidate(transactionsByLedgerStreamProvider('daily'));
          ref.invalidate(transactionsByLedgerStreamProvider('balance'));
          ref.invalidate(transactionsByLedgerStreamProvider('saving'));
        },
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          children: [
            const BrutalSectionHeader(
              title: 'Daftar Kategori Duit',
              subtitle:
                  'Pilih jenis duit untuk melihat rincian transaksi dan mengatur saldo.',
            ),
            const SizedBox(height: 16),

            // 1. Kartu Duit Utama
            _buildLedgerCard(
              context: context,
              ref: ref,
              thisDuit: DuitSelection.harian,
              isActive: activeDuit.isHarian,
              title: AppLabels.duitHarian,
              subtitle: AppLabels.descDuitHarian,
              icon: Icons.shopping_basket_rounded,
              accentColor: AppColors.duitHarian,
              onTap: () {
                ref.read(activeDuitProvider.notifier).select(DuitType.harian);
                context.push('/duit/harian');
              },
              summaryContent: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Saldo Duit Utama',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      dailyBalAsync.when(
                        data: (bal) => MoneyText(
                          amount: bal,
                          duit: 'utama',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: isDark ? Colors.white : AppColors.inkBlack,
                          ),
                        ),
                        loading: () => const Text('Memuat saldo...'),
                        error: (e, _) => const Text('Rp 0'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  dailyTxAsync.when(
                    data: (txs) => Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${txs.length} transaksi tercatat',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 2. Kartu Duit Saldo
            _buildLedgerCard(
              context: context,
              ref: ref,
              thisDuit: DuitSelection.saldo,
              isActive: activeDuit.isSaldo,
              title: AppLabels.duitSaldo,
              subtitle: AppLabels.descDuitSaldo,
              icon: Icons.account_balance_wallet_rounded,
              accentColor: AppColors.duitSaldo,
              onTap: () {
                ref.read(activeDuitProvider.notifier).select(DuitType.saldo);
                context.push('/duit/saldo');
              },
              summaryContent: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Duit Saldo',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      balanceBalAsync.when(
                        data: (bal) => MoneyText(
                          amount: bal,
                          duit: 'saldo',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: isDark ? Colors.white : AppColors.inkBlack,
                          ),
                        ),
                        loading: () => const Text('Memuat...'),
                        error: (e, _) => const Text('Rp 0'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  balanceTxAsync.when(
                    data: (txs) => Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${txs.length} transaksi tercatat',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 3. Kartu Duit Tabungan
            _buildLedgerCard(
              context: context,
              ref: ref,
              thisDuit: DuitSelection.tabungan,
              isActive: activeDuit.isTabungan,
              title: AppLabels.duitTabungan,
              subtitle: AppLabels.descDuitTabungan,
              icon: Icons.savings_rounded,
              accentColor: AppColors.duitTabungan,
              onTap: () {
                ref.read(activeDuitProvider.notifier).select(DuitType.tabungan);
                context.push('/duit/tabungan');
              },
              summaryContent: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Tabungan',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      savingBalAsync.when(
                        data: (bal) => MoneyText(
                          amount: bal,
                          duit: 'tabungan',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: isDark
                                ? AppColors.incomeBright
                                : AppColors.income,
                          ),
                        ),
                        loading: () => const Text('Memuat saldo...'),
                        error: (e, _) => const Text('Rp 0'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  savingTxAsync.when(
                    data: (txs) => Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${txs.length} transaksi tercatat',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 4. Kartu Duit Pencapaian
            _buildLedgerCard(
              context: context,
              ref: ref,
              thisDuit: DuitSelection.pencapaian,
              isActive: activeDuit.isPencapaian,
              title: AppLabels.duitPencapaian,
              subtitle: AppLabels.descDuitPencapaian,
              icon: Icons.stars_rounded,
              accentColor: AppColors.duitPencapaian,
              onTap: () {
                ref
                    .read(activeDuitProvider.notifier)
                    .select(DuitType.pencapaian);
                context.push('/duit/pencapaian');
              },
              summaryContent: goalsAsync.when(
                data: (goals) {
                  final totalCurrent =
                      goals.fold<int>(0, (sum, g) => sum + g.currentAmount);
                  final totalTarget =
                      goals.fold<int>(0, (sum, g) => sum + g.targetAmount);
                  final progress = totalTarget > 0
                      ? (totalCurrent / totalTarget).clamp(0.0, 1.0)
                      : 0.0;

                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${goals.length} Target Impian',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              MoneyText(
                                amount: totalCurrent,
                                duit: 'pencapaian',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.duitPencapaian,
                                ),
                              ),
                              Text(
                                ' (${(progress * 100).toInt()}%)',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.duitPencapaian,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      BrutalProgressBar(
                        value: progress,
                        fillColor: AppColors.duitPencapaian,
                        height: 9,
                      ),
                    ],
                  );
                },
                loading: () => const Text('Memuat target...'),
                error: (e, _) => const Text('Belum ada target'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLedgerCard({
    required BuildContext context,
    required WidgetRef ref,
    required DuitSelection thisDuit,
    required bool isActive,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accentColor,
    required VoidCallback onTap,
    required Widget summaryContent,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final badgeFg = AppColors.contrastText(accentColor);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      shadowOffset: isActive ? const Offset(4, 4) : const Offset(3, 3),
      border: Border.all(
        color: isActive
            ? (isDark ? accentColor : AppColors.inkBlack)
            : AppColors.borderFor(isDark),
        width: isActive ? 2.2 : 1.6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              BrutalIconBox(
                icon: icon,
                color: accentColor,
                iconColor: badgeFg,
                size: 46,
                iconSize: 23,
                withShadow: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (isActive) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: accentColor,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.darkStrongBorder
                                    : AppColors.inkBlack,
                                width: 1.2,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 12,
                                  color: badgeFg,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  'AKTIF',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: badgeFg,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        IconButton(
                          icon: Icon(
                            ref.watch(
                                    isDuitHiddenProvider(normalizeDuitKey(thisDuit)))
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            size: 19,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                          tooltip: ref.watch(isDuitHiddenProvider(
                                  normalizeDuitKey(thisDuit)))
                              ? 'Tampilkan Saldo'
                              : 'Sembunyikan Saldo',
                          padding: const EdgeInsets.all(4),
                          constraints: const BoxConstraints(),
                          onPressed: () {
                            ref
                                .read(duitHideBalanceProvider.notifier)
                                .toggle(normalizeDuitKey(thisDuit));
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                color: isDark ? AppColors.darkTextSecondary : AppColors.inkBlack,
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: NeoBrutal.insetDecoration(context),
            child: summaryContent,
          ),
        ],
      ),
    );
  }
}
