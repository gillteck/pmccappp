import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../data/bible_database_helper.dart';
import 'providers/bible_providers.dart';
import 'widgets/book_picker_sheet.dart';
import 'widgets/chapter_picker_sheet.dart';
import 'widgets/reader_theme_selector.dart';
import 'widgets/verse_action_toolbar.dart';
import 'widgets/bible_search_screen.dart';
import 'widgets/my_bible_screen.dart';

class BibleScreen extends ConsumerWidget {
  const BibleScreen({super.key});

  void _openBookPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) => const BookPickerSheet(),
    );
  }

  void _openChapterPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) => const ChapterPickerSheet(),
    );
  }

  void _openThemeSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) => const ReaderThemeSelector(),
    );
  }

  void _previousChapter(WidgetRef ref) {
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);

    if (chapter > 1) {
      ref.read(selectedChapterProvider.notifier).state = chapter - 1;
      ref.read(selectedVersesProvider.notifier).state = {};
      ref.read(userHistoryProvider.notifier).addHistory(book, chapter - 1);
    } else {
      final bookIndex = BibleDatabaseHelper.allBooks.indexWhere((b) => b.id == book.id);
      if (bookIndex > 0) {
        final prevBook = BibleDatabaseHelper.allBooks[bookIndex - 1];
        ref.read(selectedBookProvider.notifier).state = prevBook;
        ref.read(selectedChapterProvider.notifier).state = prevBook.totalChapters;
        ref.read(selectedVersesProvider.notifier).state = {};
        ref.read(userHistoryProvider.notifier).addHistory(prevBook, prevBook.totalChapters);
      }
    }
  }

  void _nextChapter(WidgetRef ref) {
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);

    if (chapter < book.totalChapters) {
      ref.read(selectedChapterProvider.notifier).state = chapter + 1;
      ref.read(selectedVersesProvider.notifier).state = {};
      ref.read(userHistoryProvider.notifier).addHistory(book, chapter + 1);
    } else {
      final bookIndex = BibleDatabaseHelper.allBooks.indexWhere((b) => b.id == book.id);
      if (bookIndex < BibleDatabaseHelper.allBooks.length - 1) {
        final nextBook = BibleDatabaseHelper.allBooks[bookIndex + 1];
        ref.read(selectedBookProvider.notifier).state = nextBook;
        ref.read(selectedChapterProvider.notifier).state = 1;
        ref.read(selectedVersesProvider.notifier).state = {};
        ref.read(userHistoryProvider.notifier).addHistory(nextBook, 1);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = ref.watch(selectedBookProvider);
    final chapter = ref.watch(selectedChapterProvider);
    final translation = ref.watch(selectedTranslationProvider);
    final verses = ref.watch(currentVersesProvider);
    final selectedSet = ref.watch(selectedVersesProvider);
    final fontSize = ref.watch(readerFontSizeProvider);
    final themeMode = ref.watch(readerThemeModeProvider);
    final highlights = ref.watch(userHighlightsProvider);

    // Dynamic Theme Colors
    final isDark = Theme.of(context).brightness == Brightness.dark || themeMode == 'dark';

    Color bgColor;
    Color textColor;
    if (themeMode == 'sepia') {
      bgColor = const Color(0xFFFBF0D9).withValues(alpha: 0.92);
      textColor = const Color(0xFF5F4B32);
    } else if (themeMode == 'dark') {
      bgColor = Colors.transparent;
      textColor = PMCCColors.textDarkPrimary;
    } else {
      bgColor = Colors.transparent;
      textColor = isDark ? PMCCColors.textDarkPrimary : PMCCColors.textBody;
    }

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          elevation: 0,
          title: GestureDetector(
            onTap: () => _openBookPicker(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${book.name} $chapter',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: PMCCColors.cleanWhite,
                  ),
                ),
                const Icon(Icons.arrow_drop_down_rounded, color: PMCCColors.warmGold, size: 24),
              ],
            ),
          ),
          actions: [
            // Translation Switcher Chip
            InkWell(
              onTap: () {
                final nextTranslation = translation == 'KJV' ? 'WEB' : 'KJV';
                ref.read(selectedTranslationProvider.notifier).state = nextTranslation;
              },
              borderRadius: BorderRadius.zero,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: const BoxDecoration(
                  color: PMCCColors.warmGold,
                  borderRadius: BorderRadius.zero,
                ),
                child: Text(
                  translation,
                  style: const TextStyle(
                    color: PMCCColors.deepAubergine,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),

            // Theme / Typography Settings
            IconButton(
              icon: const Icon(Icons.text_format_rounded, color: PMCCColors.cleanWhite),
              tooltip: 'Reader Settings',
              onPressed: () => _openThemeSelector(context),
            ),

            // Full Text Search
            IconButton(
              icon: const Icon(Icons.search_rounded, color: PMCCColors.cleanWhite),
              tooltip: 'Search Scriptures',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BibleSearchScreen()),
                );
              },
            ),

            // My Bible (Bookmarks, Highlights, Notes, History)
            IconButton(
              icon: const Icon(Icons.bookmark_border_rounded, color: PMCCColors.cleanWhite),
              tooltip: 'My Bible Study',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyBibleScreen()),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // Sub-header Bar: Book & Chapter Switcher Pills
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? PMCCColors.darkCard.withValues(alpha: 0.5)
                    : PMCCColors.paleLavender,
                border: Border(
                  bottom: BorderSide(
                    color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                    width: 1.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openBookPicker(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: BorderSide(
                        color: isDark ? PMCCColors.softLavender : PMCCColors.borderLightEmphasis,
                        width: 1.5,
                      ),
                      foregroundColor: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                    icon: Icon(Icons.menu_book_rounded, size: 14, color: isDark ? PMCCColors.softLavender : PMCCColors.deepAubergine),
                    label: Text(
                      book.name,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openChapterPicker(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: BorderSide(
                        color: isDark ? PMCCColors.softLavender : PMCCColors.borderLightEmphasis,
                        width: 1.5,
                      ),
                      foregroundColor: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                    icon: Icon(Icons.format_list_numbered_rounded, size: 14, color: isDark ? PMCCColors.softLavender : PMCCColors.deepAubergine),
                    label: Text(
                      'Chapter $chapter of ${book.totalChapters}',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine),
                    ),
                  ),
                ],
              ),
            ),

            // Scripture Reader Area
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                itemCount: verses.length,
                itemBuilder: (context, index) {
                  final verseObj = verses[index];
                  final isSelected = selectedSet.contains(verseObj.verse);

                  // Highlight Color Check
                  final highlightMatches = highlights.where(
                    (h) => h.bookId == book.id && h.chapter == chapter && h.verse == verseObj.verse,
                  );

                  Color? highlightBgColor;
                  if (highlightMatches.isNotEmpty) {
                    final colorHex = highlightMatches.first.colorHex;
                    highlightBgColor = Color(int.parse(colorHex)).withValues(alpha: 0.35);
                  }

                  return GestureDetector(
                    onTap: () {
                      final newSet = Set<int>.from(selectedSet);
                      if (newSet.contains(verseObj.verse)) {
                        newSet.remove(verseObj.verse);
                      } else {
                        newSet.add(verseObj.verse);
                      }
                      ref.read(selectedVersesProvider.notifier).state = newSet;
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? PMCCColors.warmGold.withValues(alpha: 0.3)
                            : highlightBgColor,
                        borderRadius: BorderRadius.zero,
                        border: isSelected
                            ? Border.all(color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta, width: 1.5)
                            : null,
                      ),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${verseObj.verse}  ',
                              style: TextStyle(
                                fontSize: fontSize - 2,
                                fontWeight: FontWeight.w900,
                                color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                              ),
                            ),
                            TextSpan(
                              text: verseObj.text,
                              style: PMCCTypography.scripture(
                                fontSize: fontSize,
                                color: textColor,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom Navigation (Previous / Next Chapter controls)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xEE240A3C) : const Color(0xF0FFFFFF),
                border: Border(
                  top: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                ),
                boxShadow: [
                  BoxShadow(
                    color: PMCCColors.deepAubergine.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _previousChapter(ref),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? const Color(0xEA1B072D) : PMCCColors.paleLavender,
                      foregroundColor: isDark ? PMCCColors.textDarkPrimary : PMCCColors.deepAubergine,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      side: BorderSide(
                        color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                        width: 1.5,
                      ),
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                    icon: Icon(Icons.arrow_back_ios_rounded, size: 14, color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine),
                    label: Text('Prev', style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine)),
                  ),
                  Text(
                    '${book.name} $chapter',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _nextChapter(ref),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                      foregroundColor: PMCCColors.cleanWhite,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                    label: const Text('Next', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
                    icon: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: PMCCColors.cleanWhite),
                  ),
                ],
              ),
            ),

            // Verse Action Bar (shown when verse(s) selected)
            const VerseActionToolbar(),
          ],
        ),
      ),
    );
  }
}
