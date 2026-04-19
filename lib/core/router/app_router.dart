import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/otp_page.dart';
import '../../features/auth/presentation/pages/pin_setup_page.dart';
import '../../features/home/presentation/pages/main_shell.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/pages_combined.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, __) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: '/otp',
        builder: (_, state) => OtpPage(phone: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: '/pin-setup',
        builder: (_, __) => const PinSetupPage(),
      ),
      GoRoute(
        path: '/kyc',
        builder: (_, __) => const KycPage(),
      ),
      ShellRoute(
        builder: (_, __, child) => MainShell(child: child),
        routes: [
          GoRoute(path: '/home',    builder: (_, __) => const HomePage()),
          GoRoute(path: '/history', builder: (_, __) => const HistoryPage()),
          GoRoute(path: '/profile', builder: (_, __) => const ProfilePage()),
        ],
      ),
      GoRoute(path: '/topup',    builder: (_, __) => const TopupPage()),
      GoRoute(path: '/cashout',  builder: (_, __) => const CashoutPage()),
      GoRoute(path: '/transfer', builder: (_, __) => const TransferPage()),
      GoRoute(path: '/qr-scan',  builder: (_, __) => const QrScanPage()),
    ],
  );
}