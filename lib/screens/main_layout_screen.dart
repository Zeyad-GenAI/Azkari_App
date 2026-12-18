import 'package:flutter/material.dart';
import '../data/app_translations.dart';
import '../theme/app_theme.dart';
import 'categories_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _selectedIndex = 0;

  void _openTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildActiveIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(icon, color: Colors.white, size: 22),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> tabs = [
      HomeScreen(onOpenCategories: () => _openTab(1)),
      const CategoriesScreen(),
      const FavoritesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: tabs[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor(context),
          border: Border(
            top: BorderSide(color: AppTheme.borderColor(context)),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _openTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.surfaceColor(context),
          elevation: 0,
          selectedItemColor: AppTheme.primaryBlue,
          unselectedItemColor: AppTheme.secondaryTextColor(context),
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: _buildActiveIcon(Icons.home),
              label: AppTranslations.tr('nav_home'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.grid_view_outlined),
              activeIcon: _buildActiveIcon(Icons.grid_view),
              label: AppTranslations.tr('nav_categories'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite_outline),
              activeIcon: _buildActiveIcon(Icons.favorite),
              label: AppTranslations.tr('nav_favorites'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              activeIcon: _buildActiveIcon(Icons.person),
              label: AppTranslations.tr('nav_profile'),
            ),
          ],
        ),
      ),
    );
  }
}
