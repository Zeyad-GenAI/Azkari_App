class ZikrModel {
  final String id;
  final String titleAr;
  final String titleEn;
  final String textAr;
  final String textEn;
  final int repeatCount;
  final String categoryId;
  final String imagePath;
  final String metaphorTitleAr;
  final String metaphorTitleEn;
  final String metaphorTextAr;
  final String metaphorTextEn;
  final String virtueAr;
  final String virtueEn;
  final String sourceAr;
  final String sourceEn;

  ZikrModel({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.textAr,
    required this.textEn,
    required this.repeatCount,
    required this.categoryId,
    required this.imagePath,
    required this.metaphorTitleAr,
    required this.metaphorTitleEn,
    required this.metaphorTextAr,
    required this.metaphorTextEn,
    required this.virtueAr,
    required this.virtueEn,
    required this.sourceAr,
    required this.sourceEn,
  });

  String getTitle(bool isArabic) => isArabic ? titleAr : titleEn;
  String getText(bool isArabic) => isArabic ? textAr : textEn;
  String getMetaphorTitle(bool isArabic) =>
      isArabic ? metaphorTitleAr : metaphorTitleEn;
  String getMetaphorText(bool isArabic) =>
      isArabic ? metaphorTextAr : metaphorTextEn;
  String getVirtue(bool isArabic) => isArabic ? virtueAr : virtueEn;
  String getSource(bool isArabic) => isArabic ? sourceAr : sourceEn;
}
