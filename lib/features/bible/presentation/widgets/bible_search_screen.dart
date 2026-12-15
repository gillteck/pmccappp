import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../core/theme/pmcc_theme.dart';
import '../../../../shared/widgets/pmcc_app_background.dart';
import '../../data/bible_database_helper.dart';
import '../providers/bible_providers.dart';

class BibleSearchScreen extends ConsumerStatefulWidget {
  const BibleSearchScreen({super.key});

  @override
  ConsumerState<BibleSearchScreen> createState() => _BibleSearchScreenState();
}

class _BibleSearchScreenState extends ConsumerState<BibleSearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildHighlightText(String text, String query, Color normalColor) {
    if (query.trim().isEmpty) {
      return Text(text, style: PMCCTypography.scripture(fontSize: 15, color: normalColor));
    }

    final spans = <TextSpan>[];
    final String lowerText = text.toLowerCase();
    final String lowerQuery = query.toLowerCase();
    int start = 0;

    while (true) {
      final index = lowerText.indexOf(lowerQuery, start);
      if (index == -1) {
        spans.add(TextSpan(text: text.substring(start)));
        break;
      }

      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index)));
      }

      spans.add(TextSpan(
        text: text.substring(index, index + query.length),
        style: const TextStyle(
          backgroundColor: PMCCColors.warmGold,
          color: PMCCColors.deepAubergine,
          fontWeight: FontWeight.bold,
        ),
      ));

      start = index + query.length;
    }

    return RichText(
      text: TextSpan(
        style: PMCCTypography.scripture(fontSize: 15, color: normalColor),
        children: spans,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(bibleSearchResultsProvider);
    final query = ref.watch(bibleSearchQueryProvider);
    final translation = ref.watch(selectedTranslationProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: TextField(
            controller: _controller,
            autofocus: true,
            style: const TextStyle(color: PMCCColors.cleanWhite),
            onChanged: (val) {
              ref.read(bibleSearchQueryProvider.notifier).state = val;
            },
            decoration: InputDecoration(
              hintText: 'Search scripture ($translation)...',
              hintStyle: const TextStyle(color: PMCCColors.softLavender),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              suffixIcon: query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: PMCCColors.cleanWhite),
                      onPressed: () {
                        _controller.clear();
                        ref.read(bibleSearchQueryProvider.notifier).state = '';
                      },
                    )
                  : null,
            ),
          ),
        ),
        body: query.trim().isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.search_rounded,
                      size: 64,
                      color: isDark ? PMCCColors.softLavender.withValues(alpha: 0.4) : PMCCColors.royalMagenta.withValues(alpha: 0.4),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Search Holy Scripture',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Type keywords, books, or topics to search $translation',
                      style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                    ),
                  ],
                ),
              )
            : results.isEmpty
                ? Center(
                    child: Text(
                      'No scriptures found matching "$query"',
                      style: TextStyle(fontSize: 16, color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final verse = results[index];
                      return InkWell(
                        onTap: () {
                          final book = BibleDatabaseHelper.allBooks.firstWhere(
                            (b) => b.id == verse.bookId,
                            orElse: () => BibleDatabaseHelper.allBooks.first,
                          );
                          ref.read(selectedBookProvider.notifier).state = book;
                          ref.read(selectedChapterProvider.notifier).state = verse.chapter;
                          ref.read(selectedVersesProvider.notifier).state = {verse.verse};
                          ref.read(userHistoryProvider.notifier).addHistory(book, verse.chapter);
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                            borderRadius: BorderRadius.zero,
                            border: Border.all(
                              color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${verse.bookName} ${verse.chapter}:${verse.verse}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                                          : PMCCColors.royalMagenta.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.zero,
                                    ),
                                    child: Text(
                                      verse.translation,
                                      style: TextStyle(
                                        color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              _buildHighlightText(
                                verse.text,
                                query,
                                isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
