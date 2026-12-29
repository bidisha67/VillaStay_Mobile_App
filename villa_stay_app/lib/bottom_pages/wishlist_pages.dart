import 'package:material_ui/material_ui.dart';
import '../data/villa_data.dart';
import '../theme/app_theme.dart';
import '../widgets/villa_card.dart';

class WishlistPages extends StatelessWidget {
  const WishlistPages({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds every time a heart is tapped anywhere in the app.
    return ValueListenableBuilder<Set<String>>(
      valueListenable: wishlist,
      builder: (context, saved, child) {
        final savedVillas = villas
            .where((villa) => saved.contains(villa.name))
            .toList();

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Your wishlist', style: AppText.title),
            const SizedBox(height: 16),
            if (savedVillas.isEmpty)
              const Text(
                'Nothing saved yet. Tap the heart on a villa to add it here.',
                style: AppText.body,
              ),
            for (final villa in savedVillas) VillaCard(villa: villa),
          ],
        );
      },
    );
  }
}