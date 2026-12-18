import 'dart:io';

import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/azkar_data.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';
import 'comic_screen.dart';
import 'garden_screen.dart';
import 'search_screen.dart';
import 'shake_screen.dart';
import 'story_mode_screen.dart';
import 'tasbih_screen.dart';
import 'visual_azkar_screen.dart';
import 'zikr_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onOpenCategories;

  const HomeScreen({super.key, required this.onOpenCategories});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openDetails(ZikrModel zikr) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ZikrDetailsScreen(zikr: zikr)),
    );
    setState(() {});
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String titleKey,
    required String subtitleKey,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppTheme.bookingGradient,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTranslations.tr(titleKey),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppTranslations.tr(subtitleKey),
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppState.isArabic;
    final Color cyan = AppTheme.cyanColor(context);
    final Color muted = AppTheme.secondaryTextColor(context);
    final double progress = AppState.todayProgress();
    final int doneCount = AppState.completedToday.length;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppTranslations.tr('hello')}, ${AppState.currentUser.fullName.split(' ').first}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppTranslations.tr('home_subtitle'),
                      style: TextStyle(color: muted, fontSize: 14),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: AppState.currentUser.profileImagePath.isNotEmpty
                      ? Image.file(
                          File(AppState.currentUser.profileImagePath),
                          width: 44,
                          height: 44,
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
                          'assets/images/z1_palm.jpg',
                          width: 44,
                          height: 44,
                          fit: BoxFit.cover,
                        ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor(context),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.borderColor(context)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: muted),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        AppTranslations.tr('search_hint'),
                        style: TextStyle(color: muted),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white, size: 18),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor(context),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.borderColor(context)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppTranslations.tr('today_progress'),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '$doneCount ${AppTranslations.tr('of_total')} ${AzkarData.azkar.length}',
                        style: TextStyle(color: cyan, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: AppTheme.borderColor(context),
                      valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.gold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$doneCount ${AppTranslations.tr('done_today')}',
                    style: TextStyle(color: muted, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildFeatureCard(
              icon: Icons.photo_library_outlined,
              titleKey: 'visual_azkar',
              subtitleKey: 'visual_subtitle',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const VisualAzkarScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.play_circle_outline,
              titleKey: 'story_mode',
              subtitleKey: 'story_subtitle',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StoryModeScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.fingerprint,
              titleKey: 'tasbih_title',
              subtitleKey: 'tasbih_subtitle',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TasbihScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.park_outlined,
              titleKey: 'garden_title',
              subtitleKey: 'garden_subtitle',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GardenScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.auto_stories_outlined,
              titleKey: 'comic_title',
              subtitleKey: 'comic_subtitle',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ComicScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            _buildFeatureCard(
              icon: Icons.vibration_outlined,
              titleKey: 'shake_title',
              subtitleKey: 'shake_subtitle',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ShakeScreen()),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppTranslations.tr('quick_categories'),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: widget.onOpenCategories,
                  child: Text(
                    AppTranslations.tr('see_all'),
                    style: TextStyle(color: cyan, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: AzkarData.categories.length,
                itemBuilder: (context, index) {
                  final cat = AzkarData.categories[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8, left: 4),
                    child: InkWell(
                      onTap: widget.onOpenCategories,
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceColor(context),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: AppTheme.borderColor(context)),
                        ),
                        child: Row(
                          children: [
                            Icon(cat.icon, size: 17, color: cyan),
                            const SizedBox(width: 6),
                            Text(cat.getTitle(isArabic), style: const TextStyle(fontSize: 13)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            Text(
              AppTranslations.tr('visual_azkar'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: AzkarData.azkar.length,
                itemBuilder: (context, index) {
                  final zikr = AzkarData.azkar[index];
                  return GestureDetector(
                    onTap: () => _openDetails(zikr),
                    child: Container(
                      width: 245,
                      margin: const EdgeInsets.only(right: 12, left: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppTheme.borderColor(context)),
                        image: DecorationImage(
                          image: AssetImage(zikr.imagePath),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppTheme.darkBackground.withAlpha(225),
                            ],
                          ),
                        ),
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              zikr.getTitle(isArabic),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${zikr.getMetaphorTitle(isArabic)} • ${zikr.repeatCount} ${AppTranslations.tr('times')}',
                              style: const TextStyle(color: AppTheme.mutedSlate, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ),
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
