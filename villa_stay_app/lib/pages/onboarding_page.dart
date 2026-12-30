import 'package:material_ui/material_ui.dart';
import '../app.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(Icons.villa_outlined, color: AppColors.darkPink),
                  SizedBox(width: 10),
                  Text('Villa Stay', style: AppText.heading),
                ],
              ),
              const SizedBox(height: 24),
              const VillaImage(height: 230),
              const SizedBox(height: 24),
              const Text(
                'YOUR NEXT GETAWAY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                  color: AppColors.darkPink,
                ),
              ),
              const SizedBox(height: 8),
              const Text('Find Your Perfect\nGetaway.', style: AppText.title),
              const SizedBox(height: 12),
              const Text(
                'Beautiful villas and peaceful places.\n'
                'Make a little room for escape.',
                style: AppText.body,
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Get Started',
                onPressed: () => goTo(context, const LoginPage()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}