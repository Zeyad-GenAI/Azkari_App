import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';
import '../widgets/zikr_card.dart';
import 'zikr_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final List<ZikrModel> favorites = AppState.getFavoriteZikr();
    final Color muted = AppTheme.secondaryTextColor(context);
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.tr('favorites_title'))),
      body: favorites.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 72, color: muted),
                    const SizedBox(height: 14),
                    Text(
                      AppTranslations.tr('no_favorites'),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppTranslations.tr('no_favorites_desc'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final zikr = favorites[index];
                return ZikrCard(
                  zikr: zikr,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ZikrDetailsScreen(zikr: zikr)),
                    );
                    setState(() {});
                  },
                  onFavoriteTap: () {
                    setState(() {
                      AppState.toggleFavorite(zikr.id);
                    });
                  },
                );
              },
            ),
    );
  }
}
