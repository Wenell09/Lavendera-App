import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavendera/config/theme/theme_bloc.dart';
import 'package:lavendera/config/typography/app_text_styles.dart';
import 'package:lavendera/core/utils/currency_formatter.dart';
import 'package:lavendera/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:lavendera/features/auth/presentation/pages/login_page.dart';
import 'package:lavendera/features/customer/presentation/pages/widgets/info_tile_widget.dart';
import 'package:lavendera/features/profile/presentation/bloc/profile_detail_bloc.dart';
import 'package:lavendera/features/subscription/domain/entities/plans.dart';
import 'package:lavendera/features/subscription/presentation/bloc/pages/plans_page.dart';
import 'package:material_ui/material_ui.dart';

class ProfileDetailPage extends StatelessWidget {
  const ProfileDetailPage({super.key});

  // Dummy status langganan mengikuti struktur data Plans
  static final _dummySubscription = _DummySubscriptionStatus(
    plan: Plans(
      code: 'PRO',
      name: 'Pro Business',
      description:
          'Untuk UMKM laundry aktif dan berkembang dengan hingga 5 outlet.',
      priceMonthly: 99000,
      priceYearly: 990000,
      limits: Limits(
        maxOutles: 5,
        maxUsers: 15,
        maxServices: -1,
        maxOrdersMonthly: -1,
      ),
      features: Features(
        financialReport: true,
        discounts: true,
        publicOrder: true,
        outletPaymentMethod: true,
        auditLogs: false,
        autoNotifications: true,
      ),
    ),
    statusLabel: 'Aktif',
    billingCycle: 'Bulanan',
    validUntil: DateTime(2027, 1, 22),
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil Saya',
          style: AppTextStyles.headlineMedium.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Unauthenticated) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
            );
          }
        },
        child: BlocBuilder<ProfileDetailBloc, ProfileDetailState>(
          builder: (context, state) {
            if (state is ProfileDetailLoading) {
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colorScheme.primary,
                ),
              );
            }
            if (state is ProfileDetailError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: 48,
                        color: colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style: AppTextStyles.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () {
                          context.read<ProfileDetailBloc>().add(
                            GetProfileRequest(),
                          );
                        },
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (state is ProfileDetailLoaded) {
              final profile = state.profile;
              final initial = profile.name.trim().isNotEmpty
                  ? profile.name.trim()[0].toUpperCase()
                  : '?';

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: Center(
                        child: Text(
                          initial,
                          style: AppTextStyles.displayLarge.copyWith(
                            color: colorScheme.primary,
                            fontSize: 34,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      profile.name,
                      style: AppTextStyles.headlineLarge.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        profile.role,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _SubscriptionSummaryCard(
                      subscription: _dummySubscription,
                      formattedValidUntil: _formatDate(
                        _dummySubscription.validUntil,
                      ),
                      onManagePlans: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const PlansPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.3,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          InfoTileWidget(
                            icon: Icons.email_outlined,
                            label: 'Email',
                            value: profile.email,
                          ),
                          const Divider(height: 28, thickness: 0.5),
                          InfoTileWidget(
                            icon: Icons.update_outlined,
                            label: 'Bergabung Pada',
                            value: _formatDate(profile.createdAt),
                          ),
                          const Divider(height: 28, thickness: 0.5),
                          BlocBuilder<ThemeBloc, ThemeState>(
                            builder: (context, themeState) {
                              return Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: colorScheme.surfaceContainerHighest
                                          .withValues(alpha: 0.4),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      themeState.themeMode == ThemeMode.dark
                                          ? Icons.dark_mode_outlined
                                          : Icons.light_mode_outlined,
                                      size: 20,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      'Mode Gelap',
                                      style: AppTextStyles.bodyLarge.copyWith(
                                        color: colorScheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Switch(
                                    value:
                                        themeState.themeMode == ThemeMode.dark,
                                    onChanged: (val) {
                                      context.read<ThemeBloc>().add(
                                        ToggleTheme(val),
                                      );
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              backgroundColor: colorScheme.surfaceContainerHigh,
                              title: Text(
                                'Logout',
                                style: AppTextStyles.headlineSmall.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              content: Text(
                                'Anda yakin ingin logout akun ini?',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(dialogContext),
                                  child: Text(
                                    'Batal',
                                    style: TextStyle(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                    context.read<AuthBloc>().add(
                                      LogoutRequest(),
                                    );
                                  },
                                  child: Text(
                                    'Ya',
                                    style: TextStyle(
                                      color: colorScheme.error,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Keluar'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.errorContainer,
                          foregroundColor: colorScheme.onErrorContainer,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class _DummySubscriptionStatus {
  final Plans plan;
  final String statusLabel;
  final String billingCycle;
  final DateTime validUntil;

  const _DummySubscriptionStatus({
    required this.plan,
    required this.statusLabel,
    required this.billingCycle,
    required this.validUntil,
  });
}

class _SubscriptionSummaryCard extends StatelessWidget {
  final _DummySubscriptionStatus subscription;
  final String formattedValidUntil;
  final VoidCallback onManagePlans;

  const _SubscriptionSummaryCard({
    required this.subscription,
    required this.formattedValidUntil,
    required this.onManagePlans,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;
    final plan = subscription.plan;
    final limits = plan.limits;

    final price = subscription.billingCycle == 'Tahunan'
        ? plan.priceYearly
        : plan.priceMonthly;

    final outletSummary = limits.maxOutles == -1
        ? 'Outlet tanpa batas'
        : '${limits.maxOutles} Outlet';
    final userSummary = limits.maxUsers == -1
        ? 'Pengguna tanpa batas'
        : '${limits.maxUsers} Pengguna';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? colorScheme.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  plan.code.toUpperCase(),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  subscription.statusLabel,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: isDark
                        ? Colors.green.shade300
                        : Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                price == 0
                    ? 'Gratis'
                    : '${CurrencyFormatter.format(price)}/${subscription.billingCycle == 'Tahunan' ? 'thn' : 'bln'}',
                style: AppTextStyles.labelLarge.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            plan.name,
            style: AppTextStyles.titleLarge.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$outletSummary • $userSummary • Berlaku s/d $formattedValidUntil',
            style: AppTextStyles.bodySmall.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: FilledButton(
              onPressed: onManagePlans,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Upgrade / Kelola Paket',
                style: AppTextStyles.labelLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
