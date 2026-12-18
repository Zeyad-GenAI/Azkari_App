import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/azkar_data.dart';
import '../models/zikr_model.dart';
import '../theme/app_theme.dart';

class ShakeScreen extends StatefulWidget {
  const ShakeScreen({super.key});

  @override
  State<ShakeScreen> createState() => _ShakeScreenState();
}

class _ShakeScreenState extends State<ShakeScreen> {
  StreamSubscription<AccelerometerEvent>? _subscription;
  ZikrModel? _current;
  int _shakeCount = 0;
  bool _golden = false;
  DateTime _lastShake = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    _subscription = accelerometerEvents.listen((AccelerometerEvent event) {
      final double magnitude = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
      if (magnitude > 20 && DateTime.now().difference(_lastShake).inMilliseconds > 1000) {
        _lastShake = DateTime.now();
        _pickRandom();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _pickRandom() {
    setState(() {
      _shakeCount += 1;
      _golden = _shakeCount % 3 == 0;
      _current = (AzkarData.azkar.toList()..shuffle()).first;
      HapticFeedback.mediumImpact();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppState.isArabic;
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.tr('shake_title')),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 12),
            Center(
              child: GestureDetector(
                onTap: _pickRandom,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppTheme.bookingGradient,
                    border: Border.all(color: AppTheme.gold, width: 3),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.phone_android_outlined, color: Colors.white, size: 56),
                      const SizedBox(height: 8),
                      Text(
                        AppTranslations.tr('shake_button'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                '${AppTranslations.tr('shake_count')}: $_shakeCount',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            if (_golden && _current != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor(context),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.gold, width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.star, color: AppTheme.gold),
                    const SizedBox(width: 8),
                    Text(
                      AppTranslations.tr('shake_golden'),
                      style: const TextStyle(
                        color: AppTheme.gold,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            if (_current == null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  AppTranslations.tr('shake_hint'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.secondaryTextColor(context),
                    fontSize: 16,
                    height: 1.7,
                  ),
                ),
              )
            else
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor(context),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _golden ? AppTheme.gold : AppTheme.borderColor(context),
                    width: _golden ? 2 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18),
                      ),
                      child: Image.asset(
                        _current!.imagePath,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            _current!.getTitle(isArabic),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _current!.getText(isArabic),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18, height: 1.8),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${_current!.repeatCount} ${AppTranslations.tr('times')} • ${_current!.getMetaphorTitle(isArabic)}',
                            style: const TextStyle(color: AppTheme.gold, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _pickRandom,
                child: Text(AppTranslations.tr('shake_button')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
