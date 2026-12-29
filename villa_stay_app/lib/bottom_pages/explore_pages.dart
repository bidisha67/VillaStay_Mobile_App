import 'package:material_ui/material_ui.dart';
import '../data/villa_data.dart';
import '../theme/app_theme.dart';
import '../widgets/villa_card.dart';

class ExplorePages extends StatefulWidget {
  final String initialQuery;

  const ExplorePages({super.key, this.initialQuery = ''});

  @override
  State<ExplorePages> createState() => _ExplorePagesState();
}

class _ExplorePagesState extends State<ExplorePages> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Keeps the villas whose name, place or tags contain the search text.
  List<Villa> _findVillas() {
    final query = _searchController.text.trim().toLowerCase();
    return villas.where((villa) {
      final details = '${villa.name} ${villa.place} ${villa.tags.join(' ')}';
      return details.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _findVillas();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Find your kind of quiet.', style: AppText.title),
        const SizedBox(height: 16),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Search by villa or destination',
            hintStyle: AppText.body,
            prefixIcon: const Icon(Icons.search, color: AppColors.darkPink),
            suffixIcon: IconButton(
              tooltip: 'Clear search',
              onPressed: () {
                setState(() {
                  _searchController.clear();
                });
              },
              icon: const Icon(Icons.close, size: 20),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(height: 16),
        Text('${results.length} villas found', style: AppText.label),
        const SizedBox(height: 16),
        if (results.isEmpty)
          const Text('Try another place or villa name.', style: AppText.body),
        for (final villa in results) VillaCard(villa: villa),
      ],
    );
  }
}