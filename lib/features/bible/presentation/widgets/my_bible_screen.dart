import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../../shared/widgets/pmcc_app_background.dart';
import '../../data/bible_database_helper.dart';
import '../providers/bible_providers.dart';

class MyBibleScreen extends ConsumerStatefulWidget {
  final int initialTab;

  const MyBibleScreen({super.key, this.initialTab = 0});

  @override
  ConsumerState<MyBibleScreen> createState() => _MyBibleScreenState();
}

class _MyBibleScreenState extends ConsumerState<MyBibleScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 3),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _navigateToPassage(String bookId, int chapter, int verse) {
    final book = BibleDatabaseHelper.allBooks.firstWhere(
      (b) => b.id == bookId,
      orElse: () => BibleDatabaseHelper.allBooks.first,
    );
    ref.read(selectedBookProvider.notifier).state = book;
    ref.read(selectedChapterProvider.notifier).state = chapter;
    ref.read(selectedVersesProvider.notifier).state = {verse};
    ref.read(userHistoryProvider.notifier).addHistory(book, chapter);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bookmarks = ref.watch(userBookmarksProvider);
    final highlights = ref.watch(userHighlightsProvider);
    final notes = ref.watch(userNotesProvider);
    final history = ref.watch(userHistoryProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('My Bible Study', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: PMCCColors.warmGold,
            labelColor: PMCCColors.warmGold,
            unselectedLabelColor: PMCCColors.softLavender,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: const [
              Tab(text: 'Bookmarks'),
              Tab(text: 'Highlights'),
              Tab(text: 'Notes'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            // Bookmarks Tab
            bookmarks.isEmpty
                ? Center(child: Text('No bookmarks saved yet.', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookmarks.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = bookmarks[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        tileColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                          side: BorderSide(
                            color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                            width: 1.5,
                          ),
                        ),
                        title: Text(
                          '${item.bookName} ${item.chapter}:${item.verse}',
                          style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                        ),
                        subtitle: Text(
                          '"${item.verseText}"',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: PMCCColors.red),
                          onPressed: () {
                            ref.read(userBookmarksProvider.notifier).removeBookmark(item.id);
                          },
                        ),
                        onTap: () => _navigateToPassage(item.bookId, item.chapter, item.verse),
                      );
                    },
                  ),

            // Highlights Tab
            highlights.isEmpty
                ? Center(child: Text('No highlighted verses yet.', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: highlights.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = highlights[index];
                      final colorVal = int.parse(item.colorHex);
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        tileColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                          side: BorderSide(
                            color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                            width: 1.5,
                          ),
                        ),
                        leading: CircleAvatar(backgroundColor: Color(colorVal), radius: 12),
                        title: Text(
                          '${item.bookName} ${item.chapter}:${item.verse}',
                          style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                        ),
                        subtitle: Text(
                          '"${item.verseText}"',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: PMCCColors.red),
                          onPressed: () {
                            ref.read(userHighlightsProvider.notifier).removeHighlight(item.id);
                          },
                        ),
                        onTap: () => _navigateToPassage(item.bookId, item.chapter, item.verse),
                      );
                    },
                  ),

            // Notes Tab
            notes.isEmpty
                ? Center(child: Text('No study notes saved yet.', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: notes.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = notes[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        tileColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                          side: BorderSide(
                            color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                            width: 1.5,
                          ),
                        ),
                        title: Text(
                          '${item.bookName} ${item.chapter}:${item.verse}',
                          style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(
                              'Note: ${item.noteText}',
                              style: TextStyle(fontWeight: FontWeight.w600, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                            ),
                            Text(
                              'Scripture: "${item.verseText}"',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: PMCCColors.red),
                          onPressed: () {
                            ref.read(userNotesProvider.notifier).removeNote(item.id);
                          },
                        ),
                        onTap: () => _navigateToPassage(item.bookId, item.chapter, item.verse),
                      );
                    },
                  ),

            // History Tab
            history.isEmpty
                ? Center(child: Text('No reading history recorded yet.', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: history.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = history[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        tileColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                          side: BorderSide(
                            color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                            width: 1.5,
                          ),
                        ),
                        leading: Icon(Icons.history_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                        title: Text(
                          '${item.bookName} Chapter ${item.chapter}',
                          style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                        ),
                        subtitle: Text(
                          'Read on: ${item.readAt.toString().substring(0, 16)}',
                          style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                        ),
                        onTap: () => _navigateToPassage(item.bookId, item.chapter, 1),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
