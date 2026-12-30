import 'package:material_ui/material_ui.dart';
import '../app.dart';
import '../bottom_pages/dashboard2_pages.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // There is no backend yet, so the account is not saved anywhere.
  void _signUp() {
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
                const SizedBox(height: 16),
                const Text('Villa Stay', style: AppText.heading),
                const SizedBox(height: 20),
                const Text('Make room for escape.', style: AppText.title),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'Full name',
                  hint: 'Your full name',
                  controller: _nameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter your full name';
                    }
                    return null;
                  },
                ),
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
                  hint: 'Create a password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.length < 8) {
                      return 'Use at least 8 characters';
                    }
                    return null;
                  },
                ),
                PrimaryButton(text: 'Create account', onPressed: _signUp),
                const SizedBox(height: 16),
                const Center(
                  child: Text('Already have an account?', style: AppText.body),
                ),
                Center(
                  child: TextButton(
                    // Login is the page underneath, so just go back to it.
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Log in', style: AppText.link),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}