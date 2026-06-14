// ============================================
// Login Page — Email/Password + Biometric
// ============================================

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:health_tracker/core/network/biometric_service.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _biometricAvailable = false;

  @override
  void initState() {
    super.initState();
    _checkBiometric();
  }

  // Check if biometric sensor is available on device
  Future<void> _checkBiometric() async {
    final available = await BiometricService.isAvailable();
    if (mounted) setState(() => _biometricAvailable = available);
  }

  // Trigger fingerprint / face authentication
  Future<void> _biometricLogin() async {
    final authenticated = await BiometricService.authenticate();
    if (!authenticated || !mounted) return;

    final box = Hive.box('auth');
    final email = box.get('email', defaultValue: '');
    final password = box.get('password', defaultValue: '');
    if (email.isNotEmpty && password.isNotEmpty) {
      context.read<AuthBloc>().add(LoginEvent(email, password));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Form(
              key: _formKey,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [Color(0xFF5B9BD5), Color(0xFF3D7AB5)]),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                              color: const Color(0xFF5B9BD5).withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8))
                        ],
                      ),
                      child: const Icon(Icons.health_and_safety_outlined,
                          size: 40, color: Colors.white),
                    ),
                    const SizedBox(height: 28),
                    Text(loc.get('app_name'),
                        style: theme.textTheme.headlineLarge),
                    const SizedBox(height: 8),
                    Text(loc.get('personal_health'),
                        style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 44),

                    // Email field
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                          labelText: loc.get('email'),
                          prefixIcon: const Icon(Icons.email_outlined)),
                      validator: (v) => v!.isEmpty ? 'Enter your email' : null,
                    ),
                    const SizedBox(height: 18),

                    // Password field
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        labelText: loc.get('password'),
                        prefixIcon: const Icon(Icons.lock_outlined),
                        suffixIcon: IconButton(
                          icon: Icon(_obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined),
                          onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      validator: (v) =>
                          v!.isEmpty ? 'Enter your password' : null,
                    ),
                    const SizedBox(height: 32),

                    // Sign In button
                    BlocConsumer<AuthBloc, AuthState>(
                      listener: (context, state) {
                        if (state is AuthSuccess) {
                          Hive.box('auth').put('email', _emailController.text);
                          Hive.box('auth')
                              .put('password', _passwordController.text);
                          Navigator.pushReplacementNamed(context, '/home');
                        } else if (state is AuthError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(state.message),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12))),
                          );
                        }
                      },
                      builder: (context, state) {
                        return SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: state is AuthLoading
                                ? null
                                : () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthBloc>().add(LoginEvent(
                                          _emailController.text,
                                          _passwordController.text));
                                    }
                                  },
                            child: state is AuthLoading
                                ? const SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2, color: Colors.white))
                                : Text(loc.get('sign_in')),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // Biometric button (only if sensor available)
                    if (_biometricAvailable)
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: theme.colorScheme.primary
                                    .withOpacity(0.3))),
                        child: IconButton(
                            onPressed: _biometricLogin,
                            icon: Icon(Icons.fingerprint,
                                color: theme.colorScheme.primary, size: 30)),
                      ),
                    const SizedBox(height: 16),

                    // Register link
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/register'),
                      child: Text(loc.get('no_account'),
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: theme.colorScheme.primary)),
                    ),
                  ]),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
