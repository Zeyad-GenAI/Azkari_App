import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/zikr_model.dart';
import 'azkar_data.dart';

class AppState {
  static VoidCallback? onUpdate;
  static bool isArabic = true;
  static bool isDarkMode = true;
  static UserModel currentUser = UserModel(
    fullName: 'Ahmed Mohamed',
    email: 'ahmed@azkari.eg',
    phone: '01012345678',
    city: 'Cairo',
  );
  static final List<String> favoriteIds = [];
  static final Set<String> completedToday = {};
  static int totalTasbih = 0;
  static int gardenCount = 0;
  static void toggleLanguage(bool arabic) {
    isArabic = arabic;
    onUpdate?.call();
  }

  static void toggleTheme(bool dark) {
    isDarkMode = dark;
    onUpdate?.call();
  }

  static String nameFromEmail(String email) {
    final String local = email.trim().split('@').first;
    final List<String> parts = local.split(RegExp(r'[._\- ]+'));
    for (final String part in parts) {
      if (part.isEmpty) {
        continue;
      }
      final String lower = part.toLowerCase();
      return lower[0].toUpperCase() + lower.substring(1);
    }
    return 'Guest';
  }

  static void applyEmailAsName(String email) {
    currentUser.email = email.trim();
    currentUser.fullName = nameFromEmail(email);
    onUpdate?.call();
  }

  static void setProfileImage(String path) {
    currentUser.profileImagePath = path;
    onUpdate?.call();
  }

  static void clearProfileImage() {
    currentUser.profileImagePath = '';
    onUpdate?.call();
  }

  static bool isFavorite(String zikrId) {
    return favoriteIds.contains(zikrId);
  }

  static void toggleFavorite(String zikrId) {
    if (favoriteIds.contains(zikrId)) {
      favoriteIds.remove(zikrId);
    } else {
      favoriteIds.add(zikrId);
    }
    onUpdate?.call();
  }

  static List<ZikrModel> getFavoriteZikr() {
    return AzkarData.azkar
        .where((z) => favoriteIds.contains(z.id))
        .toList();
  }

  static bool isDoneToday(String zikrId) {
    return completedToday.contains(zikrId);
  }

  static void markDone(String zikrId) {
    if (!completedToday.contains(zikrId)) {
      completedToday.add(zikrId);
      gardenCount += 1;
      onUpdate?.call();
    }
  }

  static void unmarkDone(String zikrId) {
    completedToday.remove(zikrId);
    onUpdate?.call();
  }

  static void addTasbih(int count) {
    totalTasbih += count;
    onUpdate?.call();
  }

  static double todayProgress() {
    if (AzkarData.azkar.isEmpty) {
      return 0;
    }
    return completedToday.length / AzkarData.azkar.length;
  }
}
