import 'package:material_ui/material_ui.dart';
import '../data/villa_data.dart';
import '../theme/app_theme.dart';
import 'app_widgets.dart';

// One villa: photo, heart button, name, rating, place and price.
class VillaCard extends StatelessWidget {
  final Villa villa;

  const VillaCard({super.key, required this.villa});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              const VillaImage(height: 170),
              Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: ValueListenableBuilder<Set<String>>(
                    valueListenable: wishlist,
                    builder: (context, saved, child) {
                      final isSaved = saved.contains(villa.name);
                      return IconButton(
                        tooltip: isSaved
                            ? 'Remove from wishlist'
                            : 'Add to wishlist',
                        onPressed: () => toggleWishlist(villa),
                        icon: Icon(
                          isSaved ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                          color: AppColors.darkPink,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: Text(villa.name, style: AppText.heading)),
              const Icon(Icons.star, size: 16, color: AppColors.darkPink),
              const SizedBox(width: 4),
              Text('${villa.rating}', style: AppText.label),
            ],
          ),
          const SizedBox(height: 2),
          Text(villa.place, style: AppText.body),
          const SizedBox(height: 4),
          Text('${villa.price} / night', style: AppText.label),
        ],
      ),
    );
  }
}