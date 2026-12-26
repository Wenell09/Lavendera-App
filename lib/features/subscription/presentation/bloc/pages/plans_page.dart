import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavendera/config/typography/app_text_styles.dart';
import 'package:lavendera/core/utils/currency_formatter.dart';
import 'package:lavendera/features/subscription/domain/entities/plans.dart';
import 'package:lavendera/features/subscription/presentation/bloc/bloc/plan/plans_bloc.dart';
import 'package:material_ui/material_ui.dart';

class PlansPage extends StatefulWidget {
  const PlansPage({super.key});

  @override
  State<PlansPage> createState() => _PlansPageState();
}

class _PlansPageState extends State<PlansPage> {
  int selectedIndex = 0; // 0 = Bulanan, 1 = Tahunan

  @override
  void initState() {
    super.initState();
    final bloc = context.read<PlansBloc>();
    if (bloc.state is! PlansLoaded) {
      bloc.add(GetPlansEvent());
    }
  }

  bool get _isYearly => selectedIndex == 1;

  void _onSelectPlan(Plans plan) {
    final period = _isYearly ? 'Tahunan' : 'Bulanan';
    final price = _isYearly ? plan.priceYearly : plan.priceMonthly;
    final priceLabel = price == 0 ? 'Gratis' : CurrencyFormatter.format(price);

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Paket ${plan.name} ($period - $priceLabel) dipilih'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Paket Langganan',
          style: AppTextStyles.headlineMedium.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: colorScheme.onSurface,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<PlansBloc, PlansState>(
          builder: (context, state) {
            if (state is PlansLoading) {
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colorScheme.primary,
                ),
              );
            }

            if (state is PlansError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: 52,
                        color: colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Gagal mendapatkan data paket langganan!',
                        style: AppTextStyles.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        onPressed: () {
                          context.read<PlansBloc>().add(GetPlansEvent());
                        },
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final plans = state is PlansLoaded ? state.plans : <Plans>[];

            return RefreshIndicator(
              onRefresh: () async {
                context.read<PlansBloc>().add(GetPlansEvent());
              },
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  Text(
                    'Pilih Paket Terbaikmu',
                    style: AppTextStyles.displaySmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Kembangkan bisnis laundry Anda bersama Lavendera sesuai kebutuhan outlet.',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _BillingCycleToggle(
                    selectedIndex: selectedIndex,
                    onChanged: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  if (plans.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: Text(
                          'Belum ada paket langganan tersedia.',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  else
                    ...plans.map(
                      (plan) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _PlanCard(
                          plan: plan,
                          isYearly: _isYearly,
                          onSelect: () => _onSelectPlan(plan),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BillingCycleToggle extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _BillingCycleToggle({
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark
            ? colorScheme.surfaceContainerHighest
            : colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleOption(
              label: 'Bulanan',
              isSelected: selectedIndex == 0,
              onTap: () => onChanged(0),
            ),
          ),
          Expanded(
            child: _ToggleOption(
              label: 'Tahunan',
              badge: 'Hemat 17%',
              isSelected: selectedIndex == 1,
              onTap: () => onChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleOption extends StatelessWidget {
  final String label;
  final String? badge;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleOption({
    required this.label,
    this.badge,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? colorScheme.onPrimary
                    : colorScheme.onSurfaceVariant,
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? colorScheme.onPrimary.withValues(alpha: 0.2)
                      : Colors.green.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badge!,
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? colorScheme.onPrimary
                        : Colors.green.shade700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final Plans plan;
  final bool isYearly;
  final VoidCallback onSelect;

  const _PlanCard({
    required this.plan,
    required this.isYearly,
    required this.onSelect,
  });

  bool get _isPro => plan.code.toUpperCase() == 'PRO';
  bool get _isEnterprise => plan.code.toUpperCase() == 'ENTERPRISE';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final price = isYearly ? plan.priceYearly : plan.priceMonthly;
    final isFree = price == 0;

    final cardColor = isDark
        ? (_isPro
              ? colorScheme.surfaceContainerHigh
              : colorScheme.surfaceContainer)
        : Colors.white;

    final borderColor = _isPro
        ? colorScheme.primary
        : colorScheme.outlineVariant.withValues(alpha: 0.7);

    final badgeColor = _isPro
        ? colorScheme.primary
        : _isEnterprise
        ? colorScheme.tertiary
        : colorScheme.secondary;

    final limits = plan.limits;
    final limitItems = [
      (
        icon: Icons.storefront_outlined,
        text: limits.maxOutles == -1
            ? 'Outlet tanpa batas'
            : limits.maxOutles == 1
            ? '1 Outlet'
            : 'Hingga ${limits.maxOutles} Outlet',
      ),
      (
        icon: Icons.people_outline_rounded,
        text: limits.maxUsers == -1
            ? 'Pengguna tanpa batas'
            : 'Hingga ${limits.maxUsers} Pengguna',
      ),
      (
        icon: Icons.local_laundry_service_outlined,
        text: limits.maxServices == -1
            ? 'Layanan tanpa batas'
            : 'Hingga ${limits.maxServices} Layanan',
      ),
      (
        icon: Icons.receipt_long_outlined,
        text: limits.maxOrdersMonthly == -1
            ? 'Pesanan bulanan tanpa batas'
            : 'Hingga ${limits.maxOrdersMonthly} Pesanan / bulan',
      ),
    ];

    final features = plan.features;
    final featureItems = [
      (label: 'Laporan Keuangan', enabled: features.financialReport),
      (label: 'Diskon & Promo', enabled: features.discounts),
      (label: 'Order Publik Pelanggan', enabled: features.publicOrder),
      (
        label: 'Metode Pembayaran Outlet',
        enabled: features.outletPaymentMethod,
      ),
      (label: 'Notifikasi Otomatis', enabled: features.autoNotifications),
      (label: 'Log Aktivitas (Audit Logs)', enabled: features.auditLogs),
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: _isPro ? 1.8 : 1),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: (_isPro ? colorScheme.primary : Colors.black)
                      .withValues(alpha: _isPro ? 0.08 : 0.04),
                  blurRadius: _isPro ? 18 : 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    plan.code.toUpperCase(),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: badgeColor,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const Spacer(),
                if (_isPro)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: colorScheme.onPrimary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Paling Populer',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              plan.name,
              style: AppTextStyles.headlineSmall.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              plan.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  isFree ? 'Gratis' : CurrencyFormatter.format(price),
                  style: AppTextStyles.displaySmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _isPro ? colorScheme.primary : colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  isFree
                      ? 'selamanya'
                      : isYearly
                      ? '/tahun'
                      : '/bulan',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (isYearly && !isFree) ...[
              const SizedBox(height: 4),
              Text(
                'Setara ${CurrencyFormatter.format(price ~/ 12)}/bulan • Hemat 2 bulan',
                style: AppTextStyles.bodySmall.copyWith(
                  color: isDark ? Colors.green.shade300 : Colors.green.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Divider(thickness: 1),
            ),
            Text(
              'Kapasitas & Batasan',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10),
            ...limitItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _PlanDetailRow(
                  icon: item.icon,
                  color: _isPro ? colorScheme.primary : colorScheme.onSurface,
                  text: item.text,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Fitur Termasuk',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10),
            ...featureItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _PlanDetailRow(
                  icon: item.enabled
                      ? Icons.check_circle_rounded
                      : Icons.cancel_outlined,
                  color: item.enabled
                      ? (isDark ? Colors.green.shade400 : Colors.green.shade600)
                      : colorScheme.onSurfaceVariant.withValues(alpha: 0.45),
                  text: item.label,
                  isMuted: !item.enabled,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: _isPro
                  ? FilledButton(
                      onPressed: onSelect,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Pilih ${plan.name}',
                        style: AppTextStyles.labelLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onPrimary,
                        ),
                      ),
                    )
                  : OutlinedButton(
                      onPressed: onSelect,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: colorScheme.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        isFree ? 'Mulai Gratis' : 'Pilih ${plan.name}',
                        style: AppTextStyles.labelLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanDetailRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final bool isMuted;

  const _PlanDetailRow({
    required this.icon,
    required this.color,
    required this.text,
    this.isMuted = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, color: color, size: 19),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isMuted
                  ? colorScheme.onSurfaceVariant.withValues(alpha: 0.55)
                  : colorScheme.onSurface,
              decoration: isMuted ? TextDecoration.lineThrough : null,
            ),
          ),
        ),
      ],
    );
  }
}
