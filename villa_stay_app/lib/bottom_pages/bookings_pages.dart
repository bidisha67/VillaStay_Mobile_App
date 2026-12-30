import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class BookingsPages extends StatelessWidget {
  const BookingsPages({super.key});

  // Dummy data
  static const List<Map<String, String>> bookings = [
    {
      'villa': 'Phewa Hillside Villa',
      'dates': '12 - 14 Feb 2027',
      'guests': '4 guests',
      'status': 'Confirmed',
    },
    {
      'villa': 'Sunrise Ridge Villa',
      'dates': '20 - 21 Mar 2027',
      'guests': '2 guests',
      'status': 'Pending',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Your bookings', style: AppText.title),
        const SizedBox(height: 16),
        for (final booking in bookings)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(booking['villa']!, style: AppText.heading),
                const SizedBox(height: 4),
                Text(
                  '${booking['dates']}, ${booking['guests']}',
                  style: AppText.body,
                ),
                const SizedBox(height: 8),
                Text(booking['status']!, style: AppText.link),
              ],
            ),
          ),
      ],
    );
  }
}