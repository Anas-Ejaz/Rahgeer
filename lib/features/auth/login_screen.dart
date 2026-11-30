import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../data/models/models.dart';
import '../guide/guide_shell.dart';
import '../tourist/tourist_shell.dart';

class LoginScreen extends StatefulWidget {
  final UserRole role;
  const LoginScreen({super.key, required this.role});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLogin = true;
  bool _obscure = true;
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    // TODO: connect real authentication here.
    final Widget home =
    widget.role == UserRole.tourist ? const TouristShell() : const GuideShell();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => home),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isGuide = widget.role == UserRole.guide;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            Text(
              _isLogin
                  ? 'Welcome back,\n${isGuide ? 'Guide' : 'Explorer'}'
                  : 'Create your\n${isGuide ? 'Guide' : 'Tourist'} account',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w600, height: 1.2),
            ),
            const SizedBox(height: 8),
            Text(
              isGuide
                  ? 'Manage your tours, packages and earnings.'
                  : 'Your next adventure is one plan away.',
              style: const TextStyle(color: AppColors.textGrey, fontSize: 15),
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(4),
              decoration:
              BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  _tab('Login', _isLogin, () => setState(() => _isLogin = true)),
                  _tab('Sign up', !_isLogin, () => setState(() => _isLogin = false)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (!_isLogin) ...[
              TextField(
                controller: _name,
                decoration: const InputDecoration(
                    hintText: 'Full name', prefixIcon: Icon(Icons.person_outline)),
              ),
              const SizedBox(height: 14),
            ],
            TextField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  hintText: 'Email', prefixIcon: Icon(Icons.mail_outline)),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _password,
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
            if (_isLogin)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Forgot password?',
                      style: TextStyle(color: AppColors.trailGreen)),
                ),
              ),
            if (isGuide && !_isLogin) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.sunrise.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: AppColors.sunrise),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Rahgeer keeps a small 2–5% service fee on each booking. '
                            'You will verify your CNIC after sign up.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            PrimaryButton(label: _isLogin ? 'Login' : 'Create account', onPressed: _submit),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _tab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? AppColors.forest : Colors.transparent,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Text(label,
              style: TextStyle(
                  color: active ? Colors.white : AppColors.textGrey,
                  fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }
}