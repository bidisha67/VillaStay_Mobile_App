import 'package:material_ui/material_ui.dart';
import '../app.dart';
import '../bottom_pages/dashboard2_pages.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // There is no backend yet, so any valid email and password will work.
  void _login() {
    if (_formKey.currentState!.validate()) {
      goToReplace(context, const Dashboard2Pages());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                const Text('Villa Stay', style: AppText.heading),
                const SizedBox(height: 20),
                const Text('Welcome back.', style: AppText.title),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'Email address',
                  hint: 'you@example.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || !value.contains('@')) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                AppTextField(
                  label: 'Password',
                  hint: 'Enter your password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your password';
                    }
                    return null;
                  },
                ),
                PrimaryButton(text: 'Log in', onPressed: _login),
                const SizedBox(height: 24),
                const Center(
                  child: Text('New to Villa Stay?', style: AppText.body),
                ),
                const SizedBox(height: 12),
                SecondaryButton(
                  text: 'Create an account',
                  onPressed: () => goTo(context, const SignupPage()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}