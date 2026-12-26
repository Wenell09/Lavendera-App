import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavendera/config/typography/app_text_styles.dart';
import 'package:lavendera/core/di/injection.dart';
import 'package:lavendera/core/router/route_names.dart';
import 'package:lavendera/features/customer/presentation/bloc/action/customer_action_bloc.dart';
import 'package:lavendera/features/customer/presentation/bloc/customer_bloc.dart';
import 'package:lavendera/features/customer/presentation/bloc/detail/customer_detail_bloc.dart';
import 'package:lavendera/features/customer/presentation/pages/widgets/dialog_widget.dart';
import 'package:lavendera/features/customer/presentation/pages/widgets/info_tile_widget.dart';
import 'package:material_ui/material_ui.dart';

class CustomerDetailPage extends StatelessWidget {
  final String customerId;
  const CustomerDetailPage({super.key, required this.customerId});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    return BlocProvider(
      create: (_) =>
          sl<CustomerDetailBloc>()..add(GetCustomerByIdRequest(id: customerId)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20,
              color: colorScheme.onSurface,
            ),
            onPressed: () => context.pop(),
          ),
          actions: [
            BlocBuilder<CustomerDetailBloc, CustomerDetailState>(
              builder: (context, state) {
                if (state is! CustomerDetailLoaded) {
                  return const SizedBox.shrink();
                }
                final customer = state.customer;
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? colorScheme.surfaceContainerHighest.withValues(
                            alpha: 0.3,
                          )
                        : Colors.grey.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.edit_outlined,
                      color: colorScheme.onSurface,
                      size: 20,
                    ),
                    onPressed: () => context.push(
                      RouteNames.editCustomer,
                      extra: customer,
                    ),
                  ),
                );
              },
            ),
            BlocBuilder<CustomerDetailBloc, CustomerDetailState>(
              builder: (context, state) {
                if (state is! CustomerDetailLoaded) {
                  return const SizedBox.shrink();
                }
                return Container(
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    color: colorScheme.errorContainer.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error,
                      size: 20,
                    ),
                    onPressed: () =>
                        _showDeleteDialog(context, state.customer.id),
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocListener<CustomerActionBloc, CustomerActionState>(
          listenWhen: (previous, current) =>
              ModalRoute.of(context)?.isCurrent ?? true,
          listener: (context, state) {
            if (state is CustomerActionSuccess) {
              context.read<CustomerBloc>().add(GetCustomersRequest());
              context.pop();
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    behavior: SnackBarBehavior.floating,
                    dismissDirection: DismissDirection.horizontal,
                  ),
                );
            } else if (state is CustomerActionError) {
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: colorScheme.error,
                    behavior: SnackBarBehavior.floating,
                    dismissDirection: DismissDirection.horizontal,
                  ),
                );
            }
          },
          child: BlocBuilder<CustomerDetailBloc, CustomerDetailState>(
            builder: (context, state) {
              if (state is CustomerDetailLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: colorScheme.primary,
                  ),
                );
              }
              if (state is CustomerDetailError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: colorScheme.onSurface,
                        ),
                        textAlign: .center,
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          final detailBloc = context.read<CustomerDetailBloc>();
                          final parent = context
                              .findAncestorWidgetOfExactType<
                                CustomerDetailPage
                              >();
                          if (parent != null) {
                            detailBloc.add(
                              GetCustomerByIdRequest(id: parent.customerId),
                            );
                          }
                        },
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                );
              }
              if (state is CustomerDetailLoaded) {
                final customer = state.customer;
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: Center(
                          child: Text(
                            customer.name.isNotEmpty
                                ? customer.name[0].toUpperCase()
                                : '?',
                            style: AppTextStyles.displayLarge.copyWith(
                              color: colorScheme.primary,
                              fontSize: 40,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        customer.name,
                        style: AppTextStyles.displaySmall.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark
                              ? colorScheme.surfaceContainer
                              : Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isDark
                                ? colorScheme.outlineVariant.withValues(
                                    alpha: 0.2,
                                  )
                                : Colors.grey.shade100,
                          ),
                        ),
                        child: Column(
                          children: [
                            InfoTileWidget(
                              icon: Icons.phone_outlined,
                              label: 'Nomor Telepon',
                              value: customer.phone,
                            ),
                            Divider(
                              height: 32,
                              thickness: 0.5,
                              color: isDark
                                  ? colorScheme.outlineVariant.withValues(
                                      alpha: 0.2,
                                    )
                                  : null,
                            ),
                            InfoTileWidget(
                              icon: Icons.location_on_outlined,
                              label: 'Alamat Lengkap',
                              value: customer.address ?? 'Alamat belum diatur',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark
                              ? colorScheme.surfaceContainer
                              : Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isDark
                                ? colorScheme.outlineVariant.withValues(
                                    alpha: 0.2,
                                  )
                                : Colors.grey.shade100,
                          ),
                        ),
                        child: Column(
                          children: [
                            InfoTileWidget(
                              icon: Icons.calendar_today_outlined,
                              label: 'Bergabung Sejak',
                              value: _formatDate(customer.createdAt),
                              iconColor: colorScheme.onSurfaceVariant,
                            ),
                          ],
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
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String customerId) async {
    final confirmed = await DialogWidget.showDeleteConfirmation(
      context,
      title: 'Hapus Pelanggan?',
      content: 'Tindakan ini tidak dapat dibatalkan. Semua data terkait pelanggan ini akan hilang.',
    );
    if (confirmed == true && context.mounted) {
      context.read<CustomerActionBloc>().add(
        DeleteCustomerActionRequest(id: customerId),
      );
    }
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
