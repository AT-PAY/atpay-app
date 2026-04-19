import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showBalance = true;
  final double _balance = 12500000;

  // Mock transactions
  final List<Map<String, dynamic>> _transactions = [
    {'title': 'Chuyển tiền cho Minh', 'time': '10:32', 'amount': -500000, 'icon': Icons.send, 'color': Color(0xFFE53935)},
    {'title': 'Nhận tiền từ Hà', 'time': '09:15', 'amount': 1200000, 'icon': Icons.download, 'color': Color(0xFF00C853)},
    {'title': 'Thanh toán QR Grab', 'time': 'Hôm qua', 'amount': -85000, 'icon': Icons.qr_code, 'color': Color(0xFF0061FF)},
    {'title': 'Nạp tiền điện thoại', 'time': 'Hôm qua', 'amount': -100000, 'icon': Icons.phone_android, 'color': Color(0xFFFB8C00)},
    {'title': 'Hoàn tiền voucher', 'time': '2 ngày trước', 'amount': 50000, 'icon': Icons.card_giftcard, 'color': Color(0xFF9C27B0)},
  ];

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(child: _buildHeader(fmt)),
          // Quick actions
          SliverToBoxAdapter(child: _buildQuickActions()),
          // Banner promo
          SliverToBoxAdapter(child: _buildPromoBanner()),
          // Recent transactions
          SliverToBoxAdapter(child: _buildTransactionHeader()),
          SliverList(delegate: SliverChildBuilderDelegate(
            (_, i) => _TransactionItem(tx: _transactions[i], fmt: fmt),
            childCount: _transactions.length,
          )),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildHeader(NumberFormat fmt) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gradientStart, Color(0xFF003DB0)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    child: const Text('N', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Xin chào,', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13)),
                        const Text('Nguyễn Văn A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Balance card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Số dư khả dụng', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13)),
                      GestureDetector(
                        onTap: () => setState(() => _showBalance = !_showBalance),
                        child: Icon(_showBalance ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: Colors.white70, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _showBalance ? fmt.format(_balance) : '••••••••',
                    style: const TextStyle(
                      color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _BalanceStat(label: 'Đã chi', value: '2.5M', color: Colors.redAccent.shade100),
                      Container(width: 0.5, height: 32, color: Colors.white24),
                      _BalanceStat(label: 'Đã nhận', value: '15M', color: Colors.greenAccent.shade100),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      _Action('Nạp tiền', Icons.add_circle_outline, '/topup', const Color(0xFF0061FF)),
      _Action('Rút tiền', Icons.remove_circle_outline, '/cashout', const Color(0xFFE53935)),
      _Action('Chuyển', Icons.send_outlined, '/transfer', const Color(0xFF00C853)),
      _Action('Quét QR', Icons.qr_code_scanner, '/qr-scan', const Color(0xFFFB8C00)),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: actions.map((a) => _QuickActionWidget(action: a)).toList(),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(colors: [Color(0xFFFF6B35), Color(0xFFFF3CAC)]),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🎁 Hoàn tiền 20%', style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16,
                )),
                const SizedBox(height: 4),
                Text('Cho mọi giao dịch hôm nay', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12)),
              ],
            ),
          ),
          Positioned(
            right: 16, top: 0, bottom: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFFFF3CAC),
                  minimumSize: const Size(80, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                ),
                child: const Text('Dùng ngay'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Giao dịch gần đây', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          GestureDetector(
            onTap: () => context.go('/history'),
            child: const Text('Xem tất cả', style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _BalanceStat extends StatelessWidget {
  final String label, value;
  final Color color;
  const _BalanceStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
        ],
      ),
    );
  }
}

class _Action {
  final String label;
  final IconData icon;
  final String route;
  final Color color;
  const _Action(this.label, this.icon, this.route, this.color);
}

class _QuickActionWidget extends StatelessWidget {
  final _Action action;
  const _QuickActionWidget({required this.action});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(action.route),
      child: Column(
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              color: action.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(action.icon, color: action.color, size: 24),
          ),
          const SizedBox(height: 6),
          Text(action.label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final Map<String, dynamic> tx;
  final NumberFormat fmt;
  const _TransactionItem({required this.tx, required this.fmt});

  @override
  Widget build(BuildContext context) {
    final isPositive = (tx['amount'] as num) > 0;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: (tx['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(tx['icon'] as IconData, color: tx['color'] as Color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 2),
                Text(tx['time'] as String, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Text(
            '${isPositive ? '+' : ''}${fmt.format(tx['amount'])}',
            style: TextStyle(
              color: isPositive ? AppColors.secondary : AppColors.error,
              fontWeight: FontWeight.w700, fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}