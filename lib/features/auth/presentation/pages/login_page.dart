import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneCtrl = TextEditingController();
  bool _loading = false;

  Future<void> _sendOtp() async {
    if (_phoneCtrl.text.trim().length < 9) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập số điện thoại hợp lệ')),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // mock API
    setState(() => _loading = false);
    if (mounted) context.go('/otp', extra: _phoneCtrl.text.trim());
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  // Logo
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [AppColors.gradientStart, AppColors.gradientEnd]),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(child: Text('AT', style: TextStyle(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800,
                    ))),
                  ),
                  const SizedBox(height: 32),
                  const Text('Xin chào! 👋', style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary, height: 1.2,
                  )),
                  const SizedBox(height: 8),
                  const Text('Nhập số điện thoại để đăng nhập\nhoặc đăng ký tài khoản ATPay',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 15, height: 1.5)),
                  const SizedBox(height: 40),
                  const Text('Số điện thoại',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.textPrimary)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    decoration: const InputDecoration(
                      hintText: '0912 345 678',
                      prefixIcon: Icon(Icons.phone_outlined, color: AppColors.textSecondary),
                    ),
                    onSubmitted: (_) => _sendOtp(),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _loading ? null : _sendOtp,
                    child: _loading
                        ? const SizedBox(height: 20, width: 20,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text('Tiếp tục'),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text('Bằng cách tiếp tục, bạn đồng ý với\nĐiều khoản & Chính sách bảo mật của ATPay',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary.withOpacity(0.7), fontSize: 12, height: 1.6)),
                  ),
                  const Spacer(),
                  // Bottom trust badges
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _TrustBadge(icon: Icons.security, label: 'Bảo mật cao'),
                      const SizedBox(width: 24),
                      _TrustBadge(icon: Icons.speed, label: 'Siêu nhanh'),
                      const SizedBox(width: 24),
                      _TrustBadge(icon: Icons.verified, label: 'Chính thống'),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TrustBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      ],
    );
  }
}