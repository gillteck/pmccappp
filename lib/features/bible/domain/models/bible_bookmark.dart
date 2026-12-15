class BibleBookmark {
  final String id;
  final String translation;
  final String bookId;
  final String bookName;
  final int chapter;
  final int verse;
  final String verseText;
  final DateTime createdAt;
  final String syncStatus;

  const BibleBookmark({
    required this.id,
    this.translation = 'KJV',
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    this.verseText = '',
    required this.createdAt,
    this.syncStatus = 'pending',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'translation': translation,
      'book_id': bookId,
      'book_name': bookName,
      'chapter': chapter,
      'verse': verse,
      'verse_text': verseText,
      'created_at': createdAt.toIso8601String(),
      'sync_status': syncStatus,
      // Backwards compatibility keys
      'bookId': bookId,
      'bookName': bookName,
      'verseText': verseText,
      'createdAt': createdAt.toIso8601String(),
      'syncStatus': syncStatus,
    };
  }

  factory BibleBookmark.fromMap(Map<String, dynamic> map) {
    return BibleBookmark(
      id: map['id'] as String,
      translation: (map['translation'] as String?) ?? 'KJV',
      bookId: (map['book_id'] as String?) ?? (map['bookId'] as String?) ?? '',
      bookName: (map['book_name'] as String?) ?? (map['bookName'] as String?) ?? '',
      chapter: map['chapter'] as int,
      verse: map['verse'] as int,
      verseText: (map['verse_text'] as String?) ?? (map['verseText'] as String?) ?? '',
      createdAt: DateTime.parse((map['created_at'] as String?) ?? (map['createdAt'] as String)),
      syncStatus: (map['sync_status'] as String?) ?? (map['syncStatus'] as String?) ?? 'pending',
    );
  }

  BibleBookmark copyWith({
    String? id,
    String? translation,
    String? bookId,
    String? bookName,
    int? chapter,
    int? verse,
    String? verseText,
    DateTime? createdAt,
    String? syncStatus,
  }) {
    return BibleBookmark(
      id: id ?? this.id,
      translation: translation ?? this.translation,
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      chapter: chapter ?? this.chapter,
      verse: verse ?? this.verse,
      verseText: verseText ?? this.verseText,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
