import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavendera/config/typography/app_text_styles.dart';
import 'package:lavendera/features/customer/presentation/pages/widgets/button_widget.dart';
import 'package:lavendera/features/customer/presentation/pages/widgets/text_field_widget.dart';
import 'package:lavendera/features/user/domain/entities/user.dart';
import 'package:lavendera/features/user/presentation/bloc/action/user_action_bloc.dart';

class EditUserPage extends StatefulWidget {
  final User user;
  const EditUserPage({super.key, required this.user});

  @override
  State<EditUserPage> createState() => _EditUserPageState();
}

class _EditUserPageState extends State<EditUserPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late bool _isActive;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
    _passwordController = TextEditingController();
    _isActive = widget.user.isActive;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Staff',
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
      body: BlocListener<UserActionBloc, UserActionState>(
        listenWhen: (previous, current) =>
            ModalRoute.of(context)?.isCurrent ?? true,
        listener: (context, state) {
          if (state is UserActionSuccess) {
            context.pop();
          } else if (state is UserActionError) {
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFieldWidget(
                  controller: _nameController,
                  label: 'Nama Lengkap',
                  hint: 'Masukkan nama pengguna',
                  prefixIcon: Icons.person_outline,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nama wajib diisi';
                    if (v.length < 2 || v.length > 150) {
                      return 'Panjang nama 2-150 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFieldWidget(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'budi@gmail.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Email wajib diisi';
                    if (v.length > 255) return 'Max 255 karakter';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFieldWidget(
                  controller: _passwordController,
                  label: 'Kata Sandi Baru (Opsional)',
                  hint: 'Kosongkan jika tidak diubah',
                  prefixIcon: Icons.lock_outline,
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validator: (v) {
                    if (v != null &&
                        v.isNotEmpty &&
                        (v.length < 8 || v.length > 72)) {
                      return 'Panjang kata sandi 8-72 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SwitchListTile(
                  title: Text(
                    'Akun Aktif',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                  activeTrackColor: colorScheme.primary,
                ),
                const SizedBox(height: 40),
                BlocBuilder<UserActionBloc, UserActionState>(
                  builder: (context, state) {
                    return ButtonWidget(
                      label: 'Perbarui Staff',
                      isLoading: state is UserActionLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final Map<String, dynamic> body = {
                            'name': _nameController.text.trim(),
                            'email': _emailController.text.trim(),
                            'is_active': _isActive,
                          };
                          if (_passwordController.text.isNotEmpty) {
                            body['password'] = _passwordController.text;
                          }
                          context.read<UserActionBloc>().add(
                            UpdateUserActionRequest(
                              id: widget.user.id,
                              body: body,
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
