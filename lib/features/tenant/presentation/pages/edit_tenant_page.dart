import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavendera/config/typography/app_text_styles.dart';
import 'package:lavendera/core/di/injection.dart';
import 'package:lavendera/features/customer/presentation/pages/widgets/text_field_widget.dart';
import 'package:lavendera/features/tenant/domain/entities/tenant.dart';
import 'package:lavendera/features/tenant/presentation/bloc/action/tenant_action_bloc.dart';

class EditTenantPage extends StatefulWidget {
  final Tenant tenant;
  const EditTenantPage({super.key, required this.tenant});

  @override
  State<EditTenantPage> createState() => _EditTenantPageState();
}

class _EditTenantPageState extends State<EditTenantPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _slugController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.tenant.name);
    _slugController = TextEditingController(text: widget.tenant.slug);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _slugController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (context) => sl<TenantActionBloc>(),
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
          title: Text(
            'Edit Bisnis',
            style: AppTextStyles.headlineMedium.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: BlocListener<TenantActionBloc, TenantActionState>(
          listener: (context, state) {
            if (state is TenantActionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  behavior: SnackBarBehavior.floating,
                  dismissDirection: DismissDirection.horizontal,
                ),
              );
              context.pop(true);
            } else if (state is TenantActionError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: colorScheme.error,
                  behavior: SnackBarBehavior.floating,
                  dismissDirection: DismissDirection.horizontal,
                ),
              );
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeaderInfo(context),
                  const SizedBox(height: 32),
                  TextFieldWidget(
                    controller: _nameController,
                    label: 'Nama Bisnis',
                    hint: 'Masukkan nama bisnis baru',
                    prefixIcon: Icons.business_outlined,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Nama wajib diisi';
                      if (v.length < 3) return 'Minimal 3 karakter';
                      if (v.length > 100) return 'Maksimal 100 karakter';
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFieldWidget(
                    controller: _slugController,
                    label: 'Slug / URL',
                    hint: 'masukkan-slug-baru',
                    prefixIcon: Icons.link_outlined,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Slug wajib diisi';
                      if (v.length < 3) return 'Minimal 3 karakter';
                      if (v.length > 100) return 'Maksimal 100 karakter';
                      if (!RegExp(r'^[a-z0-9\-]+$').hasMatch(v)) {
                        return 'Hanya boleh huruf kecil, angka, dan tanda hubung (-)';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Catatan: Mengubah slug akan mengubah URL akses bisnis Anda.',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 40),
                  BlocBuilder<TenantActionBloc, TenantActionState>(
                    builder: (context, state) {
                      final isLoading = state is TenantActionLoading;
                      return ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<TenantActionBloc>().add(
                                    UpdateTenantActionRequest(
                                      id: widget.tenant.id,
                                      body: {
                                        if (_nameController.text !=
                                            widget.tenant.name)
                                          'name': _nameController.text,
                                        if (_slugController.text !=
                                            widget.tenant.slug)
                                          'slug': _slugController.text,
                                      },
                                    ),
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                          disabledBackgroundColor:
                              colorScheme.surfaceContainerHighest,
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colorScheme.onPrimary,
                                ),
                              )
                            : Text(
                                'Simpan Perubahan',
                                style: AppTextStyles.labelLarge.copyWith(
                                  color: colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderInfo(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: colorScheme.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Informasi Penting',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Email admin (${widget.tenant.email}) tidak dapat diubah.',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
