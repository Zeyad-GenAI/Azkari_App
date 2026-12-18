import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/azkar_data.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';
import 'story_mode_screen.dart';

class VisualAzkarScreen extends StatefulWidget {
  const VisualAzkarScreen({super.key});

  @override
  State<VisualAzkarScreen> createState() => _VisualAzkarScreenState();
}

class _VisualAzkarScreenState extends State<VisualAzkarScreen> {
  final Map<String, bool> _flipped = {};

  void _flip(String id) {
    setState(() {
      _flipped[id] = !(_flipped[id] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppState.isArabic;
    final Color muted = AppTheme.secondaryTextColor(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.tr('visual_azkar')),
        actions: [
          IconButton(
            icon: const Icon(Icons.play_circle_outline),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StoryModeScreen()),
              );
              setState(() {});
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.flip, size: 16, color: AppTheme.gold),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    AppTranslations.tr('tap_to_flip'),
                    style: TextStyle(color: muted, fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                itemCount: AzkarData.azkar.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final ZikrModel zikr = AzkarData.azkar[index];
                  final bool flipped = _flipped[zikr.id] ?? false;
                  final bool done = AppState.isDoneToday(zikr.id);
                  return InkWell(
                    onTap: () => _flip(zikr.id),
                    borderRadius: BorderRadius.circular(18),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      child: flipped
                          ? Container(
                              key: ValueKey('back_${zikr.id}'),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryGreen,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    zikr.getMetaphorTitle(isArabic),
                                    style: const TextStyle(
                                      color: AppTheme.gold,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    AppTranslations.tr('why_this_picture'),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Expanded(
                                    child: SingleChildScrollView(
                                      child: Text(
                                        zikr.getMetaphorText(isArabic),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppTheme.gold,
                                        foregroundColor: Colors.black,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (done) {
                                            AppState.unmarkDone(zikr.id);
                                          } else {
                                            AppState.markDone(zikr.id);
                                          }
                                        });
                                      },
                                      child: Text(
                                        done
                                            ? AppTranslations.tr('done')
                                            : AppTranslations.tr('mark_done'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Container(
                              key: ValueKey('front_${zikr.id}'),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: AppTheme.borderColor(context),
                                ),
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
                                      AppTheme.darkBackground.withAlpha(230),
                                    ],
                                  ),
                                ),
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (done)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.gold,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          AppTranslations.tr('done'),
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    const SizedBox(height: 6),
                                    Text(
                                      zikr.getTitle(isArabic),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${zikr.repeatCount} ${AppTranslations.tr('times')}',
                                      style: const TextStyle(
                                        color: AppTheme.gold,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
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
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.play_circle_outline),
        label: Text(AppTranslations.tr('story_mode')),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const StoryModeScreen()),
          );
          setState(() {});
        },
      ),
    );
  }
}
