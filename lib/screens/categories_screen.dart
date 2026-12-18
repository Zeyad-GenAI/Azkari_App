import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/azkar_data.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';
import '../widgets/zikr_card.dart';
import 'zikr_details_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String _selectedCategoryId = 'all';

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppState.isArabic;
    final Color cyan = AppTheme.cyanColor(context);
    final List<ZikrModel> filtered = AzkarData.byCategory(_selectedCategoryId);
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.tr('all_categories'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AzkarData.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final cat = AzkarData.categories[index];
              final bool isSelected = _selectedCategoryId == cat.id;
              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedCategoryId = isSelected ? 'all' : cat.id;
                  });
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.primaryGreen : AppTheme.surfaceColor(context),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? AppTheme.primaryGreen : AppTheme.borderColor(context),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(cat.icon, color: isSelected ? Colors.white : cyan, size: 28),
                      const SizedBox(height: 8),
                      Text(
                        cat.getTitle(isArabic),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : null,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${filtered.length} ${AppTranslations.tr('azkar_found')}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              if (_selectedCategoryId != 'all')
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedCategoryId = 'all';
                    });
                  },
                  child: Text(AppTranslations.tr('all'), style: TextStyle(color: cyan)),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ...filtered.map(
            (zikr) => ZikrCard(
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
            ),
          ),
        ],
      ),
    );
  }
}
