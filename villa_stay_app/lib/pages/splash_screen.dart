import 'package:material_ui/material_ui.dart';
import '../app.dart';
import '../theme/app_theme.dart';
import 'onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _openNextPage();
  }

  Future<void> _openNextPage() async {
    await Future.delayed(const Duration(seconds: 2));
    // Stop if this screen was closed while waiting.
    if (!mounted) return;
    goToReplace(context, const OnboardingPage());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.lightPink,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.villa_outlined, size: 80, color: AppColors.darkPink),
            SizedBox(height: 16),
            Text('Villa Stay', style: AppText.title),
            SizedBox(height: 6),
            Text('Find your perfect getaway', style: AppText.body),
          ],
        ),
      ),
    );
  }
}