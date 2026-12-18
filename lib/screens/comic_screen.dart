import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../data/comic_data.dart';
import '../theme/app_theme.dart';

class ComicScreen extends StatefulWidget {
  const ComicScreen({super.key});

  @override
  State<ComicScreen> createState() => _ComicScreenState();
}

class _ComicScreenState extends State<ComicScreen> {
  final PageController _controller = PageController();
  bool _reading = false;
  int _storyIndex = 0;
  int _panelIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openStory(int index) {
    setState(() {
      _storyIndex = index;
      _panelIndex = 0;
      _reading = true;
    });
  }

  void _closeReader() {
    setState(() {
      _reading = false;
      _panelIndex = 0;
    });
  }

  void _nextPanel() {
    final ComicStory story = ComicData.stories[_storyIndex];
    if (_panelIndex < story.panels.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finishStory() {
    final ComicStory story = ComicData.stories[_storyIndex];
    AppState.markDone(story.zikrId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppTranslations.tr('finished_zikr'))),
    );
    setState(() {
      _reading = false;
      _panelIndex = 0;
    });
  }

  Widget _buildDots(int count, int current) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        return Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: i == current ? AppTheme.gold : AppTheme.borderColor(context),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppState.isArabic;
    if (_reading) {
      final ComicStory story = ComicData.stories[_storyIndex];
      final bool isLast = _panelIndex == story.panels.length - 1;
      return Scaffold(
        appBar: AppBar(
          title: Text(story.getTitle(isArabic)),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _closeReader,
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: _closeReader,
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildDots(story.panels.length, _panelIndex),
              const SizedBox(height: 12),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: story.panels.length,
                  onPageChanged: (i) {
                    setState(() {
                      _panelIndex = i;
                    });
                  },
                  itemBuilder: (context, index) {
                    final ComicPanel panel = story.panels[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                panel.imagePath,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            panel.getCaption(isArabic),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              height: 1.7,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${index + 1} / ${story.panels.length}',
                            style: TextStyle(
                              color: AppTheme.secondaryTextColor(context),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLast ? _finishStory : _nextPanel,
                    child: Text(
                      isLast
                          ? AppTranslations.tr('mark_done')
                          : AppTranslations.tr('story_next'),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.tr('comic_title')),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text(
                AppTranslations.tr('comic_choose'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                itemCount: ComicData.stories.length,
                itemBuilder: (context, index) {
                  final ComicStory story = ComicData.stories[index];
                  return InkWell(
                    onTap: () => _openStory(index),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceColor(context),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppTheme.borderColor(context)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(18),
                                topRight: Radius.circular(18),
                              ),
                              child: Image.asset(
                                story.panels.first.imagePath,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              story.getTitle(isArabic),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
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
