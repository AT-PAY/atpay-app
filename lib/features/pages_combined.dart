import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';

// ─────────────────────────────── TOP-UP ───────────────────────────────
class TopupPage extends StatefulWidget {
  const TopupPage({super.key});
  @override State<TopupPage> createState() => _TopupPageState();
}

class _TopupPageState extends State<TopupPage> {
  final _amountCtrl = TextEditingController();
  final _presets = [100000, 200000, 500000, 1000000, 2000000, 5000000];
  bool _loading = false;

  @override
  void dispose() { _amountCtrl.dispose(); super.dispose(); }

  Future<void> _topup() async {
    if (_amountCtrl.text.isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _loading = false);
    if (mounted) {
      _showSuccess('Nạp tiền thành công!');
    }
  }

  void _showSuccess(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check_circle, color: AppColors.secondary, size: 64),
          const SizedBox(height: 16),
          Text(msg, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Số dư sẽ được cập nhật trong vài giây', textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () { Navigator.pop(context); context.go('/home'); },
            child: const Text('Về trang chủ')),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
    return Scaffold(
      appBar: AppBar(title: const Text('Nạp tiền'), backgroundColor: Colors.white),
      backgroundColor: AppColors.surface,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _SectionCard(children: [
                const Text('Nguồn nạp tiền', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface, borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                  ),
                  child: const Row(children: [
                    Icon(Icons.account_balance, color: AppColors.primary),
                    SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Vietcombank', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('****6789', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ])),
                    Icon(Icons.check_circle, color: AppColors.primary, size: 20),
                  ]),
                ),
              ]),
              const SizedBox(height: 16),
              _SectionCard(children: [
                const Text('Số tiền cần nạp', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                TextField(
                  controller: _amountCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
                  decoration: const InputDecoration(
                    hintText: '0', prefixText: '₫ ',
                    prefixStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 16),
                Wrap(spacing: 8, runSpacing: 8, children: _presets.map((p) =>
                  ActionChip(
                    label: Text(fmt.format(p), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    backgroundColor: AppColors.surface,
                    side: const BorderSide(color: AppColors.divider),
                    onPressed: () => setState(() => _amountCtrl.text = p.toString()),
                  )).toList(),
                ),
              ]),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : _topup,
                child: _loading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Nạp tiền'),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────── CASHOUT ───────────────────────────────
class CashoutPage extends StatefulWidget {
  const CashoutPage({super.key});
  @override State<CashoutPage> createState() => _CashoutPageState();
}

class _CashoutPageState extends State<CashoutPage> {
  final _amountCtrl = TextEditingController();

  @override
  void dispose() { _amountCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rút tiền'), backgroundColor: Colors.white),
      backgroundColor: AppColors.surface,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _SectionCard(children: [
                const Text('Tài khoản nhận', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider)),
                  child: const Row(children: [
                    Icon(Icons.account_balance, color: AppColors.primary),
                    SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Vietcombank', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('****6789', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ])),
                    Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  ]),
                ),
              ]),
              const SizedBox(height: 16),
              _SectionCard(children: [
                const Text('Số tiền rút', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                TextField(
                  controller: _amountCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
                  decoration: const InputDecoration(hintText: '0', prefixText: '₫ ',
                    prefixStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
                ),
                const SizedBox(height: 8),
                const Text('Phí rút: 0.5% (tối thiểu 5,000₫)',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ]),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: () {}, child: const Text('Rút tiền')),
            ]),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────── TRANSFER ───────────────────────────────
class TransferPage extends StatefulWidget {
  const TransferPage({super.key});
  @override State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  final _phoneCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _phoneCtrl.dispose(); _amountCtrl.dispose(); _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chuyển tiền P2P'), backgroundColor: Colors.white),
      backgroundColor: AppColors.surface,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              _SectionCard(children: [
                const Text('Người nhận', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    hintText: 'Nhập số điện thoại',
                    prefixIcon: Icon(Icons.person_outline),
                    suffixIcon: Icon(Icons.contacts_outlined),
                  ),
                ),
              ]),
              const SizedBox(height: 16),
              _SectionCard(children: [
                const Text('Số tiền', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                TextField(
                  controller: _amountCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
                  decoration: const InputDecoration(hintText: '0', prefixText: '₫ ',
                    prefixStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
                ),
              ]),
              const SizedBox(height: 16),
              _SectionCard(children: [
                const Text('Lời nhắn (tuỳ chọn)', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                TextField(controller: _noteCtrl,
                  decoration: const InputDecoration(hintText: 'Nhập nội dung chuyển tiền'),
                ),
              ]),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : () {
                  setState(() => _loading = true);
                  Future.delayed(const Duration(seconds: 1)).then((_) {
                    setState(() => _loading = false);
                  });
                },
                child: _loading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Chuyển tiền'),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────── QR SCAN (web fallback) ───────────────────────────────
class QrScanPage extends StatelessWidget {
  const QrScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quét QR'), backgroundColor: Colors.white),
      backgroundColor: AppColors.surface,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            width: 200, height: 200,
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: const Icon(Icons.qr_code_scanner, size: 80, color: AppColors.primary),
          ),
          const SizedBox(height: 24),
          const Text('Camera QR không khả dụng trên Web', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 8),
          const Text('Nhập mã QR thủ công bên dưới', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(children: [
              const TextField(decoration: InputDecoration(hintText: 'Nhập mã QR hoặc merchantId')),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () {}, child: const Text('Thanh toán')),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ─────────────────────────────── HISTORY ───────────────────────────────
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
    final txs = [
      {'title': 'Chuyển tiền cho Minh', 'date': '19/04/2026 10:32', 'amount': -500000, 'status': 'SETTLED', 'type': 'P2P'},
      {'title': 'Nhận tiền từ Hà', 'date': '19/04/2026 09:15', 'amount': 1200000, 'status': 'SETTLED', 'type': 'P2P'},
      {'title': 'Thanh toán QR Grab', 'date': '18/04/2026 20:05', 'amount': -85000, 'status': 'SETTLED', 'type': 'QR'},
      {'title': 'Nạp tiền điện thoại', 'date': '18/04/2026 15:30', 'amount': -100000, 'status': 'SETTLED', 'type': 'BILL'},
      {'title': 'Nạp ví từ VCB', 'date': '17/04/2026 11:00', 'amount': 5000000, 'status': 'SETTLED', 'type': 'TOPUP'},
      {'title': 'Hoàn tiền voucher', 'date': '17/04/2026 09:00', 'amount': 50000, 'status': 'REFUNDED', 'type': 'PROMO'},
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Lịch sử giao dịch'),
        backgroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.filter_list), onPressed: () {})],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: txs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final tx = txs[i];
          final isPositive = (tx['amount'] as int) > 0;
          final statusColor = tx['status'] == 'REFUNDED' ? AppColors.warning : AppColors.secondary;
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.divider)),
            child: Row(children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(tx['type'] as String, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.primary))),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tx['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 2),
                Text(tx['date'] as String, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                  child: Text(tx['status'] as String, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
              ])),
              Text(
                '${isPositive ? '+' : ''}${fmt.format(tx['amount'])}',
                style: TextStyle(color: isPositive ? AppColors.secondary : AppColors.error,
                  fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ]),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────── KYC ───────────────────────────────
class KycPage extends StatefulWidget {
  const KycPage({super.key});
  @override State<KycPage> createState() => _KycPageState();
}

class _KycPageState extends State<KycPage> {
  bool _cccdUploaded = false;
  bool _selfieUploaded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xác minh danh tính (KYC)'), backgroundColor: Colors.white),
      backgroundColor: AppColors.surface,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.warning.withOpacity(0.3))),
                child: const Row(children: [
                  Icon(Icons.info_outline, color: AppColors.warning),
                  SizedBox(width: 12),
                  Expanded(child: Text('Xác minh để tăng hạn mức lên 100,000,000₫/ngày',
                    style: TextStyle(color: AppColors.warning, fontSize: 13))),
                ]),
              ),
              const SizedBox(height: 20),
              _UploadCard(
                title: 'Ảnh CCCD (mặt trước & sau)',
                icon: Icons.credit_card,
                uploaded: _cccdUploaded,
                onTap: () => setState(() => _cccdUploaded = true),
              ),
              const SizedBox(height: 12),
              _UploadCard(
                title: 'Ảnh selfie khuôn mặt',
                icon: Icons.face,
                uploaded: _selfieUploaded,
                onTap: () => setState(() => _selfieUploaded = true),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _cccdUploaded && _selfieUploaded ? () => context.go('/home') : null,
                child: const Text('Gửi xét duyệt'),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _UploadCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool uploaded;
  final VoidCallback onTap;
  const _UploadCard({required this.title, required this.icon, required this.uploaded, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: uploaded ? AppColors.secondary : AppColors.divider, width: uploaded ? 1.5 : 1),
        ),
        child: Row(children: [
          Icon(icon, color: uploaded ? AppColors.secondary : AppColors.textSecondary, size: 28),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(uploaded ? 'Đã tải lên ✓' : 'Nhấn để chọn ảnh',
              style: TextStyle(color: uploaded ? AppColors.secondary : AppColors.textSecondary, fontSize: 13)),
          ])),
          if (uploaded) const Icon(Icons.check_circle, color: AppColors.secondary),
        ]),
      ),
    );
  }
}

// ─────────────────────────────── PROFILE ───────────────────────────────
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('Cá nhân'), backgroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: const Text('N', style: TextStyle(fontSize: 32, color: AppColors.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 12),
              const Text('Nguyễn Văn A', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const Text('0912 345 678', style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.warning.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                child: const Text('CHƯA XÁC MINH', style: TextStyle(color: AppColors.warning, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          _MenuSection(items: [
            _MenuItem(Icons.verified_user_outlined, 'Xác minh danh tính (KYC)', () => context.go('/kyc')),
            _MenuItem(Icons.account_balance_outlined, 'Liên kết ngân hàng', () {}),
            _MenuItem(Icons.lock_outlined, 'Đổi mã PIN', () {}),
          ]),
          const SizedBox(height: 8),
          _MenuSection(items: [
            _MenuItem(Icons.help_outline, 'Hỗ trợ & Khiếu nại', () {}),
            _MenuItem(Icons.description_outlined, 'Điều khoản sử dụng', () {}),
            _MenuItem(Icons.logout, 'Đăng xuất', () => context.go('/login'), color: AppColors.error),
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuSection({required this.items});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider)),
      child: Column(children: items.map((item) => item.build(context)).toList()),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  const _MenuItem(this.icon, this.label, this.onTap, {this.color});

  Widget build(BuildContext ctx) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.textPrimary, size: 22),
      title: Text(label, style: TextStyle(color: color ?? AppColors.textPrimary, fontWeight: FontWeight.w500)),
      trailing: color == null ? const Icon(Icons.chevron_right, color: AppColors.textSecondary) : null,
      onTap: onTap,
    );
  }
}

// ─────────────────────────────── SHARED WIDGET ───────────────────────────────
class _SectionCard extends StatelessWidget {
  final List<Widget> children;
  const _SectionCard({required this.children});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }
}