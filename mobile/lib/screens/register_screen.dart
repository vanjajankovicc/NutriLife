import 'package:flutter/material.dart';
import '../widgets/app_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Registracija')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Icon(Icons.person_add, size: 56, color: colors.primary),
              const SizedBox(height: 12),
              const Text('Napravi svoj nalog'),
              const SizedBox(height: 24),
              const AppTextField(label: 'Ime i prezime'),
              const SizedBox(height: 16),
              const AppTextField(label: 'Email'),
              const SizedBox(height: 16),
              const AppTextField(label: 'Lozinka', obscureText: true),
              const SizedBox(height: 16),
              const AppTextField(label: 'Potvrdi lozinku', obscureText: true),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {},
                child: const Text('Registruj se'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}