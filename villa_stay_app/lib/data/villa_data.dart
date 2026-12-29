import 'package:material_ui/material_ui.dart';

class Villa {
  final String name;
  final String place;
  final String price;
  final double rating;
  final List<String> tags;

  const Villa({
    required this.name,
    required this.place,
    required this.price,
    required this.rating,
    required this.tags,
  });
}

// Dummy data. A real app would load this from a database or an API.
const List<Villa> villas = [
  Villa(
    name: 'Phewa Hillside Villa',
    place: 'Lakeside, Pokhara',
    price: 'Rs. 12,000',
    rating: 4.9,
    tags: ['Pool', 'Mountain', 'Couple'],
  ),
  Villa(
    name: 'The Timber House',
    place: 'Sarangkot, Pokhara',
    price: 'Rs. 8,500',
    rating: 4.8,
    tags: ['Mountain', 'Family'],
  ),
  Villa(
    name: 'Lakeside Garden Villa',
    place: 'Lakeside, Pokhara',
    price: 'Rs. 10,500',
    rating: 4.8,
    tags: ['Pool', 'Family'],
  ),
  Villa(
    name: 'Sunrise Ridge Villa',
    place: 'Nagarkot',
    price: 'Rs. 9,500',
    rating: 4.7,
    tags: ['Mountain', 'Couple'],
  ),
  Villa(
    name: 'Sal Forest Villa',
    place: 'Sauraha, Chitwan',
    price: 'Rs. 8,000',
    rating: 4.6,
    tags: ['Pool', 'Family'],
  ),
];

// Names of the villas the user has saved.
// Widgets that listen to this rebuild whenever its value changes.
final ValueNotifier<Set<String>> wishlist = ValueNotifier<Set<String>>({});

void toggleWishlist(Villa villa) {
  final updated = {...wishlist.value};
  if (updated.contains(villa.name)) {
    updated.remove(villa.name);
  } else {
    updated.add(villa.name);
  }
  wishlist.value = updated;
}