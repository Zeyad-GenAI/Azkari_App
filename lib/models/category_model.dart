import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String titleEn;
  final String titleAr;
  final IconData icon;
  final Color color;

  CategoryModel({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.icon,
    required this.color,
  });

  String getTitle(bool isArabic) => isArabic ? titleAr : titleEn;
}
