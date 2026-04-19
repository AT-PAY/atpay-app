import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class OtpPage extends StatefulWidget {
  final String phone;
  const OtpPage({super.key, required this.phone});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final List<TextEditingController> _ctrls = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(6, (_) => FocusNode());
  bool _loading = false;
  int _countdown = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
    // auto-focus first field
    WidgetsBinding.instance.addPostFrameCallback((_) => _nodes[0].requestFocus());
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_countdown == 0) { t.cancel(); return; }
      setState(() => _countdown--);
    });
  }

  void _onDigit(int index, String val) {
    if (val.length == 1 && index < 5) _nodes[index + 1].requestFocus();
    if (val.isEmpty && index > 0) _nodes[index - 1].requestFocus();
    final otp = _ctrls.map((c) => c.text).join();
    if (otp.length == 6) _verify(otp);
  }

  Future<void> _verify(String otp) async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // mock
    setState(() => _loading = false);
    if (mounted) context.go('/pin-setup');
  }

  void _resend() {
    setState(() => _countdown = 60);
    _startTimer();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Đã gửi lại OTP')));
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _ctrls) c.dispose();
    for (final n in _nodes) n.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Text('Xác thực OTP', style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textPrimary,
                )),
                const SizedBox(height: 8),
                Text('Mã OTP gồm 6 số đã được gửi đến\n${widget.phone}',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 15, height: 1.5)),
                const SizedBox(height: 40),
                // OTP boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (i) => _OtpBox(
                    controller: _ctrls[i],
                    focusNode: _nodes[i],
                    onChanged: (v) => _onDigit(i, v),
                  )),
                ),
                const SizedBox(height: 32),
                if (_loading)
                  const Center(child: CircularProgressIndicator())
                else
                  ElevatedButton(
                    onPressed: () {
                      final otp = _ctrls.map((c) => c.text).join();
                      if (otp.length == 6) _verify(otp);
                    },
                    child: const Text('Xác nhận'),
                  ),
                const SizedBox(height: 20),
                Center(
                  child: _countdown > 0
                      ? Text('Gửi lại sau ${_countdown}s',
                          style: const TextStyle(color: AppColors.textSecondary))
                      : TextButton(
                          onPressed: _resend,
                          child: const Text('Gửi lại OTP', style: TextStyle(color: AppColors.primary)),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 56,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppColors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.divider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: onChanged,
      ),
    );
  }
}