class ComicPanel {
  final String imagePath;
  final String captionAr;
  final String captionEn;

  const ComicPanel({
    required this.imagePath,
    required this.captionAr,
    required this.captionEn,
  });

  String getCaption(bool isArabic) => isArabic ? captionAr : captionEn;
}

class ComicStory {
  final String zikrId;
  final String titleAr;
  final String titleEn;
  final List<ComicPanel> panels;

  const ComicStory({
    required this.zikrId,
    required this.titleAr,
    required this.titleEn,
    required this.panels,
  });

  String getTitle(bool isArabic) => isArabic ? titleAr : titleEn;
}

class ComicData {
  static const List<ComicStory> stories = [
    ComicStory(
      zikrId: 'z1',
      titleAr: 'سبحان الله وبحمده',
      titleEn: 'SubhanAllah wa bihamdihi',
      panels: [
        ComicPanel(
          imagePath: 'assets/images/c1_p1.jpg',
          captionAr: 'رجل يمشي وحده في صحراء حارة جافة بلا ظل.',
          captionEn: 'A man walks alone in a hot, dry desert with no shade.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c1_p2.jpg',
          captionAr: 'يقول: سبحان الله وبحمده.',
          captionEn: 'He says: SubhanAllah wa bihamdihi.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c1_p3.jpg',
          captionAr: 'تتغرس له نخلة في الجنة.',
          captionEn: 'A palm tree grows for him in Paradise.',
        ),
      ],
    ),
    ComicStory(
      zikrId: 'z2',
      titleAr: 'آية الكرسي',
      titleEn: 'Ayat al-Kursi',
      panels: [
        ComicPanel(
          imagePath: 'assets/images/c2_p1.jpg',
          captionAr: 'يأتي الليل ويشعر الرجل بالخوف في الظلام.',
          captionEn: 'Night comes and the man feels afraid in the dark.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c2_p2.jpg',
          captionAr: 'يقرأ آية الكرسي.',
          captionEn: 'He recites Ayat al-Kursi.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c2_p3.jpg',
          captionAr: 'ينام آمناً، محمياً كأنه داخل حصن قوي.',
          captionEn: 'He sleeps safe, protected like inside a strong fortress.',
        ),
      ],
    ),
    ComicStory(
      zikrId: 'z3',
      titleAr: 'المعوذات',
      titleEn: 'Al-Muawwidhat',
      panels: [
        ComicPanel(
          imagePath: 'assets/images/c3_p1.jpg',
          captionAr: 'الشر يقترب من كل جهة.',
          captionEn: 'Harm and evil approach from every side.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c3_p2.jpg',
          captionAr: 'يقرأ السور الثلاث: الإخلاص والفلق والناس.',
          captionEn: 'He recites the three surahs: Al-Ikhlas, Al-Falaq and An-Nas.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c3_p3.jpg',
          captionAr: 'يحتمي تحت مظلة قوية، آمناً من كل شر.',
          captionEn: 'He is sheltered under a strong umbrella, safe from all harm.',
        ),
      ],
    ),
    ComicStory(
      zikrId: 'z4',
      titleAr: 'لا حول ولا قوة إلا بالله',
      titleEn: 'La hawla wa la quwwata illa billah',
      panels: [
        ComicPanel(
          imagePath: 'assets/images/c4_p1.jpg',
          captionAr: 'رجل يشعر بالضعف ولا قوة له على تغيير حاله.',
          captionEn: 'A man feels weak and has no strength to change his situation.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c4_p2.jpg',
          captionAr: 'يقول: لا حول ولا قوة إلا بالله.',
          captionEn: 'He says: La hawla wa la quwwata illa billah.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c4_p3.jpg',
          captionAr: 'يجد كنزاً من ذهب، كنزاً من كنوز الجنة.',
          captionEn: 'He finds a golden treasure, a treasure from the treasures of Paradise.',
        ),
      ],
    ),
    ComicStory(
      zikrId: 'z5',
      titleAr: 'الاستغفار',
      titleEn: 'Istighfar',
      panels: [
        ComicPanel(
          imagePath: 'assets/images/c5_p1.jpg',
          captionAr: 'الأرض جافة ومغبرة، لا ينبت فيها شيء.',
          captionEn: 'The land is dry and dusty, nothing grows.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c5_p2.jpg',
          captionAr: 'يقول: أستغفر الله وأتوب إليه.',
          captionEn: 'He says: Astaghfirullah wa atoobu ilayh.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c5_p3.jpg',
          captionAr: 'ينزل المطر ويغسل الأرض، فتخضر من جديد.',
          captionEn: 'Rain falls and washes the land, and it turns green again.',
        ),
      ],
    ),
    ComicStory(
      zikrId: 'z6',
      titleAr: 'الصلاة على النبي',
      titleEn: 'Salat upon the Prophet',
      panels: [
        ComicPanel(
          imagePath: 'assets/images/c6_p1.jpg',
          captionAr: 'يومه مظلم وثقيل، وقلبه متعب.',
          captionEn: 'His day is dark and heavy, and his heart feels tired.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c6_p2.jpg',
          captionAr: 'يصلي ويسلم على النبي محمد.',
          captionEn: 'He sends blessings upon the Prophet Muhammad.',
        ),
        ComicPanel(
          imagePath: 'assets/images/c6_p3.jpg',
          captionAr: 'يمتلئ يومه بالنور ويشعر قلبه بالطمأنينة.',
          captionEn: 'Light fills his day and his heart feels peace.',
        ),
      ],
    ),
  ];
}
