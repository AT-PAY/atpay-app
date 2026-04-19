class PinConfirmDialog extends StatelessWidget {
  final VoidCallback onConfirmed;
  const PinConfirmDialog({required this.onConfirmed});

  static Future<bool?> show(BuildContext context, {required VoidCallback onConfirmed}) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => PinConfirmDialog(onConfirmed: onConfirmed),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24, right: 24, top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Nhập PIN xác nhận',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Pinput(
            length: 6,
            obscureText: true,
            onCompleted: (pin) {
              Navigator.pop(context, true);
              onConfirmed();
            },
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}