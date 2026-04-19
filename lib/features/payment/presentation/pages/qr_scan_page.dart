import 'package:mobile_scanner/mobile_scanner.dart';

class QrScanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quét QR thanh toán')),
      body: Stack(
        children: [
          MobileScanner(
            onDetect: (capture) {
              final barcode = capture.barcodes.first;
              if (barcode.rawValue != null) {
                context.go('/qr-confirm', extra: barcode.rawValue);
              }
            },
          ),
          // Overlay khung quét
          Center(child: QrScanOverlay()),
        ],
      ),
    );
  }
}