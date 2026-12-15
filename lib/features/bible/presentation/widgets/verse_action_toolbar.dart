import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../domain/models/bible_bookmark.dart';
import '../../domain/models/bible_highlight.dart';
import '../../domain/models/bible_note.dart';
import '../providers/bible_providers.dart';

class VerseActionToolbar extends ConsumerWidget {
  const VerseActionToolbar({super.key});

  void _copySelectedVerses(BuildContext context, WidgetRef ref) {
    final selectedSet = ref.read(selectedVersesProvider);
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);
    final translation = ref.read(selectedTranslationProvider);
    final verses = ref.read(currentVersesProvider);

    final selectedList = verses.where((v) => selectedSet.contains(v.verse)).toList()
      ..sort((a, b) => a.verse.compareTo(b.verse));

    final text = selectedList.map((v) => '${v.verse}. ${v.text}').join('\n');
    final formatted = '$text\n— ${book.name} $chapter ($translation)';

    Clipboard.setData(ClipboardData(text: formatted));
    ref.read(selectedVersesProvider.notifier).state = {};
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Selected verses copied to clipboard!')),
    );
  }

  void _shareSelectedVerses(WidgetRef ref) {
    final selectedSet = ref.read(selectedVersesProvider);
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);
    final translation = ref.read(selectedTranslationProvider);
    final verses = ref.read(currentVersesProvider);

    final selectedList = verses.where((v) => selectedSet.contains(v.verse)).toList()
      ..sort((a, b) => a.verse.compareTo(b.verse));

    final text = selectedList.map((v) => '${v.verse}. ${v.text}').join('\n');
    final formatted = '$text\n— ${book.name} $chapter ($translation)\nPMCC 4th Watch App';

    Share.share(formatted);
    ref.read(selectedVersesProvider.notifier).state = {};
  }

  Future<void> _bookmarkSelectedVerses(BuildContext context, WidgetRef ref) async {
    final selectedSet = ref.read(selectedVersesProvider);
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);
    final verses = ref.read(currentVersesProvider);

    for (final vNum in selectedSet) {
      final verseObj = verses.firstWhere((v) => v.verse == vNum);
      final bookmark = BibleBookmark(
        id: '${book.id}_${chapter}_$vNum',
        bookId: book.id,
        bookName: book.name,
        chapter: chapter,
        verse: vNum,
        verseText: verseObj.text,
        createdAt: DateTime.now(),
      );
      await ref.read(userBookmarksProvider.notifier).addBookmark(bookmark);
    }

    ref.read(selectedVersesProvider.notifier).state = {};
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verse(s) bookmarked!')),
      );
    }
  }

  Future<void> _highlightSelectedVerses(BuildContext context, WidgetRef ref, String colorHex) async {
    final selectedSet = ref.read(selectedVersesProvider);
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);
    final verses = ref.read(currentVersesProvider);

    for (final vNum in selectedSet) {
      final verseObj = verses.firstWhere((v) => v.verse == vNum);
      final highlight = BibleHighlight(
        id: '${book.id}_${chapter}_$vNum',
        bookId: book.id,
        bookName: book.name,
        chapter: chapter,
        verse: vNum,
        verseText: verseObj.text,
        colorHex: colorHex,
        createdAt: DateTime.now(),
      );
      await ref.read(userHighlightsProvider.notifier).addHighlight(highlight);
    }

    ref.read(selectedVersesProvider.notifier).state = {};
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Highlight saved!')),
      );
    }
  }

  void _addNoteDialog(BuildContext context, WidgetRef ref) {
    final selectedSet = ref.read(selectedVersesProvider);
    final book = ref.read(selectedBookProvider);
    final chapter = ref.read(selectedChapterProvider);
    final verses = ref.read(currentVersesProvider);

    final firstVerse = selectedSet.first;
    final verseObj = verses.firstWhere((v) => v.verse == firstVerse);
    final noteController = TextEditingController();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
          ),
          title: Text(
            'Note for ${book.name} $chapter:$firstVerse',
            style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '"${verseObj.text}"',
                style: TextStyle(fontStyle: FontStyle.italic, fontSize: 13, color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteController,
                maxLines: 4,
                style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Type your reflection or study note here...',
                  hintStyle: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.zero,
                    borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () async {
                if (noteController.text.trim().isNotEmpty) {
                  final note = BibleNote(
                    id: '${book.id}_${chapter}_$firstVerse',
                    bookId: book.id,
                    bookName: book.name,
                    chapter: chapter,
                    verse: firstVerse,
                    verseText: verseObj.text,
                    noteText: noteController.text.trim(),
                    createdAt: DateTime.now(),
                  );
                  await ref.read(userNotesProvider.notifier).saveNote(note);
                  ref.read(selectedVersesProvider.notifier).state = {};
                  if (context.mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Note saved!')),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                foregroundColor: PMCCColors.cleanWhite,
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              child: const Text('Save Note', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSet = ref.watch(selectedVersesProvider);
    if (selectedSet.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? PMCCColors.darkCard : PMCCColors.deepAubergine,
        borderRadius: BorderRadius.zero,
        border: const Border(
          top: BorderSide(color: PMCCColors.softLavender, width: 1.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${selectedSet.length} verse(s) selected',
                style: const TextStyle(
                  color: PMCCColors.warmGold,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: PMCCColors.cleanWhite, size: 20),
                onPressed: () {
                  ref.read(selectedVersesProvider.notifier).state = {};
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Action Buttons Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.content_copy_rounded, color: PMCCColors.cleanWhite),
                tooltip: 'Copy',
                onPressed: () => _copySelectedVerses(context, ref),
              ),
              IconButton(
                icon: const Icon(Icons.share_rounded, color: PMCCColors.cleanWhite),
                tooltip: 'Share',
                onPressed: () => _shareSelectedVerses(ref),
              ),
              IconButton(
                icon: const Icon(Icons.bookmark_add_rounded, color: PMCCColors.cleanWhite),
                tooltip: 'Bookmark',
                onPressed: () => _bookmarkSelectedVerses(context, ref),
              ),
              IconButton(
                icon: const Icon(Icons.note_add_rounded, color: PMCCColors.cleanWhite),
                tooltip: 'Add Note',
                onPressed: () => _addNoteDialog(context, ref),
              ),
            ],
          ),
          const Divider(color: PMCCColors.softLavender, height: 16),

          // 4 Highlight Colors: Cyan, Gold, Orange, Blue
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Highlight: ',
                style: TextStyle(color: PMCCColors.cleanWhite, fontSize: 13),
              ),
              const SizedBox(width: 8),
              _buildColorDot(context, ref, '0xFF00BCD4', const Color(0xFF00BCD4)),
              const SizedBox(width: 12),
              _buildColorDot(context, ref, '0xFFFFD700', const Color(0xFFFFD700)),
              const SizedBox(width: 12),
              _buildColorDot(context, ref, '0xFFFF9800', const Color(0xFFFF9800)),
              const SizedBox(width: 12),
              _buildColorDot(context, ref, '0xFF2196F3', const Color(0xFF2196F3)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorDot(BuildContext context, WidgetRef ref, String hexStr, Color color) {
    return InkWell(
      onTap: () => _highlightSelectedVerses(context, ref, hexStr),
      child: CircleAvatar(
        radius: 14,
        backgroundColor: color,
      ),
    );
  }
}
