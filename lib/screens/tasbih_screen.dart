import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/azkar_data.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';

class TasbihScreen extends StatefulWidget {
  final ZikrModel? initialZikr;

  const TasbihScreen({super.key, this.initialZikr});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int _count = 0;
  int _target = 33;
  late ZikrModel _zikr;
  bool _reached = false;

  @override
  void initState() {
    super.initState();
    _zikr = widget.initialZikr ?? AzkarData.azkar.first;
  }

  void _tap() {
    HapticFeedback.lightImpact();
    setState(() {
      _count += 1;
      AppState.addTasbih(1);
      if (_count >= _target && !_reached) {
        _reached = true;
        AppState.markDone(_zikr.id);
      }
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _reached = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppState.isArabic;
    final Color muted = AppTheme.secondaryTextColor(context);
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.tr('tasbih_title'))),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
            DropdownButtonFormField<String>(
              value: _zikr.id,
              decoration: InputDecoration(
                labelText: AppTranslations.tr('tasbih_choose_zikr'),
              ),
              items: AzkarData.azkar.map((z) {
                return DropdownMenuItem<String>(
                  value: z.id,
                  child: Text(z.getTitle(isArabic)),
                );
              }).toList(),
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() {
                  _zikr = AzkarData.byId(value);
                  _count = 0;
                  _reached = false;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              _zikr.getText(isArabic),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize:
                    _zikr.getText(isArabic).length > 100 ? 20 : 24,
                height: 1.8,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${AppTranslations.tr('tasbih_target')}: $_target',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [33, 100].map((t) {
                final bool selected = _target == t;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text('$t'),
                    selected: selected,
                    selectedColor: AppTheme.primaryGreen,
                    labelStyle: TextStyle(color: selected ? Colors.white : null),
                    onSelected: (_) {
                      setState(() {
                        _target = t;
                        _count = 0;
                        _reached = false;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _tap,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTheme.brandGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryGreen.withAlpha(90),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$_count',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      AppTranslations.tr('tasbih_count'),
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_reached)
              Text(
                AppTranslations.tr('tasbih_done_msg'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.primaryGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: Text(AppTranslations.tr('tasbih_reset')),
            ),
            const SizedBox(height: 20),
            Text(
              '${AppTranslations.tr('tasbih_count')}: ${AppState.totalTasbih}',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    ));
  }
}
