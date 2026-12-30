import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'bookings_pages.dart';
import 'explore_pages.dart';
import 'home_pages.dart';
import 'profile_pages.dart';
import 'wishlist_pages.dart';

class Dashboard2Pages extends StatefulWidget {
  const Dashboard2Pages({super.key});

  @override
  State<Dashboard2Pages> createState() => _Dashboard2PagesState();
}

class _Dashboard2PagesState extends State<Dashboard2Pages> {
  int _selectedIndex = 0;

  // What the Explore tab should search for when Home opens it.
  String _exploreQuery = '';
  Key _exploreKey = UniqueKey();

  void _changeTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openExplore(String query) {
    setState(() {
      _exploreQuery = query;
      _exploreKey = UniqueKey(); // a new key restarts the Explore page
      _selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // IndexedStack shows one page but keeps the others in memory,
        // so each tab remembers its scroll position.
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            HomePages(onExplore: _openExplore),
            ExplorePages(key: _exploreKey, initialQuery: _exploreQuery),
            const WishlistPages(),
            const BookingsPages(),
            ProfilePages(onChangeTab: _changeTab),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // needed for more than 3 tabs
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.darkPink,
        unselectedItemColor: AppColors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: _selectedIndex,
        onTap: _changeTab,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}