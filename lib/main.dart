import 'package:flutter/material.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
 
void main() {
  runApp(const ATPay());
}
 
class ATPay extends StatelessWidget {
  const ATPay({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ATPay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}