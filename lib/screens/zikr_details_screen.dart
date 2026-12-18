import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';
import 'tasbih_screen.dart';

class ZikrDetailsScreen extends StatefulWidget {
  final ZikrModel zikr;

  const ZikrDetailsScreen({super.key, required this.zikr});

  @override
  State<ZikrDetailsScreen> createState() => _ZikrDetailsScreenState();
}

class _ZikrDetailsScreenState extends State<ZikrDetailsScreen> {
  late int _remaining;

  @override
  void initState() {
    super.initState();
    _remaining = widget.zikr.repeatCount;
  }

  @override
  Widget build(BuildContext context) {
    final ZikrModel zikr = widget.zikr;
    final bool isArabic = AppState.isArabic;
    final Color muted = AppTheme.secondaryTextColor(context);
    final Color cyan = AppTheme.cyanColor(context);
    final bool done = AppState.isDoneToday(zikr.id);
    final bool favorite = AppState.isFavorite(zikr.id);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(zikr.imagePath, fit: BoxFit.cover),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  favorite ? Icons.favorite : Icons.favorite_border,
                  color: favorite ? AppTheme.roseRed : Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    AppState.toggleFavorite(zikr.id);
                  });
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          zikr.getTitle(isArabic),
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppTheme.gold.withAlpha(30),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${zikr.repeatCount} ${AppTranslations.tr('times')}',
                          style: const TextStyle(color: AppTheme.goldDark, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    zikr.getMetaphorTitle(isArabic),
                    style: TextStyle(color: cyan, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor(context),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.borderColor(context)),
                    ),
                    child: Text(
                      zikr.getText(isArabic),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, height: 2.0, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              if (_remaining > 0) {
                                _remaining -= 1;
                              }
                              if (_remaining == 0) {
                                AppState.markDone(zikr.id);
                              }
                            });
                          },
                          icon: const Icon(Icons.check),
                          label: Text(
                            '${AppTranslations.tr('said_it')} ($_remaining ${AppTranslations.tr('remaining')})',
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (done) ...[
                    const SizedBox(height: 8),
                    Text(
                      AppTranslations.tr('finished_zikr'),
                      style: const TextStyle(color: AppTheme.primaryGreen, fontWeight: FontWeight.bold),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withAlpha(20),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.primaryGreen.withAlpha(60)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTranslations.tr('why_this_picture'),
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          zikr.getMetaphorText(isArabic),
                          style: const TextStyle(height: 1.6),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.gold.withAlpha(20),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.gold.withAlpha(60)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTranslations.tr('virtue'),
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(zikr.getVirtue(isArabic), style: const TextStyle(height: 1.6)),
                        const SizedBox(height: 8),
                        Text(
                          '${AppTranslations.tr('source')}: ${zikr.getSource(isArabic)}',
                          style: TextStyle(color: muted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: zikr.getText(isArabic)));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(AppTranslations.tr('copied'))),
                            );
                          },
                          icon: const Icon(Icons.copy),
                          label: Text(AppTranslations.tr('copy_text')),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TasbihScreen(initialZikr: zikr),
                              ),
                            );
                          },
                          icon: const Icon(Icons.fingerprint),
                          label: Text(AppTranslations.tr('open_tasbih')),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
