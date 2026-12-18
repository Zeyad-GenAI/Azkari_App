import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/azkar_data.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';
import '../widgets/zikr_card.dart';
import 'zikr_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _searchText = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ZikrModel> _results() {
    final String q = _searchText.trim();
    if (q.isEmpty) {
      return AzkarData.azkar;
    }
    final String lower = q.toLowerCase();
    return AzkarData.azkar.where((z) {
      return z.titleAr.contains(q) ||
          z.titleEn.toLowerCase().contains(lower) ||
          z.textAr.contains(q) ||
          z.metaphorTitleAr.contains(q) ||
          z.metaphorTitleEn.toLowerCase().contains(lower) ||
          z.categoryId.contains(lower);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final Color muted = AppTheme.secondaryTextColor(context);
    final List<ZikrModel> results = _results();
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.tr('app_name'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              autofocus: true,
              onChanged: (value) {
                setState(() {
                  _searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: AppTranslations.tr('search_hint'),
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 64, color: muted),
                          const SizedBox(height: 12),
                          Text(
                            AppTranslations.tr('no_results'),
                            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppTranslations.tr('try_other_keyword'),
                            textAlign: TextAlign.center,
                            style: TextStyle(color: muted),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final zikr = results[index];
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
            ),
          ],
        ),
      ),
    );
  }
}
