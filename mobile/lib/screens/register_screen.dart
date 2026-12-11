import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../utils/validators.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthProvider>().login(_emailController.text);
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const AppLogo(size: 72),
                const SizedBox(height: 16),
                Text(
                  'Napravi nalog',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.pink,
                      ),
                ),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'Ime i prezime',
                  controller: _nameController,
                  validator: (v) => Validators.required(v ?? '', 'Ime i prezime'),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Email',
                  controller: _emailController,
                  validator: (v) => Validators.email(v ?? ''),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Lozinka',
                  obscureText: true,
                  controller: _passwordController,
                  validator: (v) => Validators.password(v ?? ''),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Potvrdi lozinku',
                  obscureText: true,
                  controller: _confirmController,
                  validator: (v) => Validators.confirmPassword(
                    v ?? '',
                    _passwordController.text,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _register,
                  child: const Text('Registruj se'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}