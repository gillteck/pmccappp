import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../providers/bible_providers.dart';

class ChapterPickerSheet extends ConsumerWidget {
  const ChapterPickerSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = ref.watch(selectedBookProvider);
    final currentChapter = ref.watch(selectedChapterProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? PMCCColors.darkBackground : PMCCColors.cleanWhite,
            borderRadius: BorderRadius.zero,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.zero,
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Text(
                      '${book.name} — Select Chapter',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                          ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.close_rounded, color: isDark ? PMCCColors.cleanWhite : PMCCColors.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: book.totalChapters,
                  itemBuilder: (context, index) {
                    final chapterNum = index + 1;
                    final isSelected = chapterNum == currentChapter;

                    return InkWell(
                      onTap: () {
                        ref.read(selectedChapterProvider.notifier).state = chapterNum;
                        ref.read(selectedVersesProvider.notifier).state = {};
                        ref.read(userHistoryProvider.notifier).addHistory(book, chapterNum);
                        Navigator.pop(context);
                      },
                      borderRadius: BorderRadius.zero,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                              : (isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite),
                          borderRadius: BorderRadius.zero,
                          border: Border.all(
                            color: isSelected
                                ? (isDark ? PMCCColors.borderDarkEmphasis : PMCCColors.deepAubergine)
                                : (isDark ? PMCCColors.borderDark : PMCCColors.borderLight),
                            width: isSelected ? 2.0 : 1.5,
                          ),
                          boxShadow: [
                            if (isSelected)
                              BoxShadow(
                                color: PMCCColors.royalMagenta.withValues(alpha: 0.4),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '$chapterNum',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isSelected
                                  ? PMCCColors.cleanWhite
                                  : (isDark
                                      ? PMCCColors.textDarkPrimary
                                      : PMCCColors.textPrimary),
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
        );
      },
    );
  }
}
