import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _slides = [
    {
      'image': 'assets/images/z7_sunrise.jpg',
      'titleKey': 'onboard_1_title',
      'descKey': 'onboard_1_desc',
    },
    {
      'image': 'assets/images/z1_palm.jpg',
      'titleKey': 'onboard_2_title',
      'descKey': 'onboard_2_desc',
    },
    {
      'image': 'assets/images/z8_sunset.jpg',
      'titleKey': 'onboard_3_title',
      'descKey': 'onboard_3_desc',
    },
  ];

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLast = _currentIndex == _slides.length - 1;
    final bool isDark = AppState.isDarkMode;
    final Color baseColor =
        isDark ? AppTheme.darkBackground : AppTheme.lightBackground;
    final Color titleColor =
        isDark ? Colors.white : AppTheme.lightHeading;
    final Color descColor =
        isDark ? AppTheme.mutedSlate : AppTheme.lightSecondary;
    final Color pillBg =
        isDark ? AppTheme.darkSurface : Colors.white;
    final Color pillText =
        isDark ? Colors.white : AppTheme.lightHeading;
    final Color pillBorder = isDark
        ? Colors.white.withAlpha(45)
        : AppTheme.lightBorder;

    return Scaffold(
      backgroundColor: baseColor,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _slides.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    _slides[index]['image']!,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.45, 0.80, 1.0],
                        colors: [
                          baseColor.withAlpha(140),
                          Colors.transparent,
                          baseColor.withAlpha(235),
                          baseColor,
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildTopPill(
                        color: pillBg,
                        textColor: pillText,
                        borderColor: pillBorder,
                        label: AppState.isArabic ? 'EN' : 'عربي',
                        onTap: () {
                          setState(() {
                            AppState.toggleLanguage(!AppState.isArabic);
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildIconPill(
                        color: pillBg,
                        iconColor: pillText,
                        borderColor: pillBorder,
                        icon: AppState.isDarkMode
                            ? Icons.light_mode
                            : Icons.dark_mode,
                        onTap: () {
                          setState(() {
                            AppState.toggleTheme(!AppState.isDarkMode);
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildTopPill(
                        color: isDark ? AppTheme.skipPill : pillBg,
                        textColor: pillText,
                        borderColor: pillBorder,
                        label: AppTranslations.tr('skip'),
                        onTap: _goToLogin,
                      ),
                    ],
                  ),

                  const Spacer(),

                  Text(
                    AppTranslations.tr(_slides[_currentIndex]['titleKey']!),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppTranslations.tr(_slides[_currentIndex]['descKey']!),
                    style: TextStyle(
                      fontSize: 15,
                      color: descColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 28),

                  if (!isLast)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: List.generate(_slides.length, (index) {
                            final bool active = index == _currentIndex;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.only(right: 6),
                              width: active ? 30 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: active
                                    ? AppTheme.gold
                                    : AppTheme.inactiveDot,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            );
                          }),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: AppTheme.primaryGreen,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryGreen.withAlpha(140),
                                blurRadius: 18,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: IconButton(
                            iconSize: 26,
                            padding: const EdgeInsets.all(14),
                            icon: const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_slides.length, (index) {
                            final bool active = index == _currentIndex;
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: active ? 30 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: active
                                    ? AppTheme.gold
                                    : AppTheme.inactiveDot,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 20),
                        CustomButton(
                          text: AppTranslations.tr('get_started'),
                          onPressed: _goToLogin,
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconPill(
      {required Color color,
      required Color iconColor,
      required Color borderColor,
      required IconData icon,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor),
        ),
        child: Icon(icon, color: iconColor, size: 16),
      ),
    );
  }

  Widget _buildTopPill(
      {required Color color,
      required Color textColor,
      required Color borderColor,
      required String label,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
