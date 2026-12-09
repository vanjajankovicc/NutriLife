import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _login() {
    context.read<AuthProvider>().login(_emailController.text);
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const AppLogo(size: 80),
                const SizedBox(height: 16),
                Text(
                  'Prijavi se',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.pink,
                      ),
                ),
                const SizedBox(height: 32),
                AppTextField(label: 'Email', controller: _emailController),
                const SizedBox(height: 16),
                const AppTextField(label: 'Lozinka', obscureText: true),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _login,
                  child: const Text('Prijavi se'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => context.push('/register'),
                  child: const Text('Nemaš nalog? Registruj se'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}