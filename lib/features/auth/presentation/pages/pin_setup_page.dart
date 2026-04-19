import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class PinSetupPage extends StatefulWidget {
  const PinSetupPage({super.key});

  @override
  State<PinSetupPage> createState() => _PinSetupPageState();
}

class _PinSetupPageState extends State<PinSetupPage> {
  String _pin = '';
  String _confirmPin = '';
  bool _confirming = false;
  String? _error;

  void _onKey(String digit) {
    setState(() {
      _error = null;
      if (!_confirming) {
        if (_pin.length < 6) {
          _pin += digit;
          if (_pin.length == 6) {
            Future.delayed(const Duration(milliseconds: 300), () {
              setState(() => _confirming = true);
            });
          }
        }
      } else {
        if (_confirmPin.length < 6) {
          _confirmPin += digit;
          if (_confirmPin.length == 6) {
            _submit();
          }
        }
      }
    });
  }

  void _onDelete() {
    setState(() {
      _error = null;
      if (_confirming) {
        if (_confirmPin.isNotEmpty) _confirmPin = _confirmPin.substring(0, _confirmPin.length - 1);
      } else {
        if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1);
      }
    });
  }

  Future<void> _submit() async {
    if (_pin != _confirmPin) {
      setState(() {
        _error = 'Mã PIN không khớp, vui lòng thử lại';
        _confirmPin = '';
      });
      return;
    }
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final currentPin = _confirming ? _confirmPin : _pin;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Icon(Icons.lock_outline, size: 48, color: AppColors.primary),
              const SizedBox(height: 16),
              Text(
                _confirming ? 'Xác nhận mã PIN' : 'Tạo mã PIN',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                _confirming ? 'Nhập lại mã PIN vừa tạo' : 'Mã PIN gồm 6 số để xác nhận giao dịch',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 15),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // PIN dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 16, height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < currentPin.length ? AppColors.primary : AppColors.divider,
                  ),
                )),
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(_error!, style: const TextStyle(color: AppColors.error, fontSize: 14)),
              ],
              const SizedBox(height: 40),
              // Keypad
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    _KeyRow(['1','2','3']),
                    _KeyRow(['4','5','6']),
                    _KeyRow(['7','8','9']),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const SizedBox(width: 72),
                        _KeyButton(label: '0', onTap: () => _onKey('0')),
                        SizedBox(
                          width: 72, height: 72,
                          child: IconButton(
                            onPressed: _onDelete,
                            icon: const Icon(Icons.backspace_outlined, size: 24, color: AppColors.textPrimary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _KeyRow(List<String> digits) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: digits.map((d) => _KeyButton(label: d, onTap: () => _onKey(d))).toList(),
    );
  }
}

class _KeyButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _KeyButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72, height: 72,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: Center(child: Text(label, style: const TextStyle(
          fontSize: 26, fontWeight: FontWeight.w500, color: AppColors.textPrimary,
        ))),
      ),
    );
  }
}