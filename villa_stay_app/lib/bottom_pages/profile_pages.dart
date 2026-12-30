import 'package:material_ui/material_ui.dart';
import '../app.dart';
import '../pages/login_page.dart';
import '../theme/app_theme.dart';

class ProfilePages extends StatelessWidget {
  // Lets this page switch to another bottom tab.
  final void Function(int index) onChangeTab;

  const ProfilePages({super.key, required this.onChangeTab});

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Coming soon')));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Your little travel corner', style: AppText.title),
        const SizedBox(height: 24),
        const Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.lightPink,
              child: Icon(Icons.person, size: 32, color: AppColors.darkPink),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Dummy data: change this to your own name.
                  Text('Guest User', style: AppText.heading),
                  Text('guest@example.com', style: AppText.body),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _menuItem(
          Icons.calendar_today_outlined,
          'My bookings',
          () => onChangeTab(3),
        ),
        _menuItem(Icons.favorite_border, 'Wishlist', () => onChangeTab(2)),
        _menuItem(
          Icons.person_outline,
          'Personal information',
          () => _comingSoon(context),
        ),
        _menuItem(
          Icons.help_outline,
          'Help and support',
          () => _comingSoon(context),
        ),
        _menuItem(
          Icons.settings_outlined,
          'Settings',
          () => _comingSoon(context),
        ),
        _menuItem(
          Icons.logout,
          'Log out',
          () => goToReplace(context, const LoginPage()),
        ),
      ],
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icon, color: AppColors.darkPink),
          title: Text(title, style: AppText.label),
          trailing: const Icon(Icons.chevron_right, color: AppColors.grey),
          onTap: onTap,
        ),
        const Divider(height: 1, color: AppColors.border),
      ],
    );
  }
}