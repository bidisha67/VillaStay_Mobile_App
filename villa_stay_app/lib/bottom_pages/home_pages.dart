import 'package:material_ui/material_ui.dart';
import '../data/villa_data.dart';
import '../theme/app_theme.dart';
import '../widgets/villa_card.dart';

class HomePages extends StatelessWidget {
  // Called with a search word when the user wants to explore.
  final void Function(String query) onExplore;

  const HomePages({super.key, required this.onExplore});

  static const List<String> destinations = [
    'Pokhara',
    'Nagarkot',
    'Chitwan',
    'Lakeside',
    'Sarangkot',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Namaste, welcome', style: AppText.link),
        const SizedBox(height: 6),
        const Text('Where would you\nlike to escape?', style: AppText.title),
        const SizedBox(height: 20),
        _searchBox(),
        const SizedBox(height: 24),
        const Text('Popular destinations', style: AppText.heading),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final place in destinations)
              ActionChip(
                label: Text(place),
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.border),
                onPressed: () => onExplore(place),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _category(Icons.landscape_outlined, 'Mountain'),
            const SizedBox(width: 10),
            _category(Icons.pool, 'Pool'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _category(Icons.favorite_border, 'Couple'),
            const SizedBox(width: 10),
            _category(Icons.groups_outlined, 'Family'),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            const Expanded(
              child: Text('A stay to remember', style: AppText.heading),
            ),
            TextButton(
              onPressed: () => onExplore(''),
              child: const Text('See all', style: AppText.link),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Show only the first three villas on the dashboard.
        for (final villa in villas.take(3)) VillaCard(villa: villa),
      ],
    );
  }

  Widget _searchBox() {
    return InkWell(
      onTap: () => onExplore(''),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: AppColors.grey),
            SizedBox(width: 10),
            Expanded(
              child: Text('Search by villa or destination', style: AppText.body),
            ),
          ],
        ),
      ),
    );
  }

  Widget _category(IconData icon, String name) {
    return Expanded(
      child: InkWell(
        onTap: () => onExplore(name),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: AppColors.darkPink),
              const SizedBox(width: 8),
              Expanded(child: Text(name, style: AppText.label)),
            ],
          ),
        ),
      ),
    );
  }
}