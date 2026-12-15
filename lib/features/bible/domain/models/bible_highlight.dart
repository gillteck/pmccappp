class BibleHighlight {
  final String id;
  final String translation;
  final String bookId;
  final String bookName;
  final int chapter;
  final int verse;
  final String verseText;
  final String colorHex;
  final DateTime createdAt;
  final String syncStatus;

  const BibleHighlight({
    required this.id,
    this.translation = 'KJV',
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    this.verseText = '',
    required this.colorHex,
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
      'color_hex': colorHex,
      'created_at': createdAt.toIso8601String(),
      'sync_status': syncStatus,
      // Backwards compatibility keys
      'bookId': bookId,
      'bookName': bookName,
      'verseText': verseText,
      'colorHex': colorHex,
      'createdAt': createdAt.toIso8601String(),
      'syncStatus': syncStatus,
    };
  }

  factory BibleHighlight.fromMap(Map<String, dynamic> map) {
    return BibleHighlight(
      id: map['id'] as String,
      translation: (map['translation'] as String?) ?? 'KJV',
      bookId: (map['book_id'] as String?) ?? (map['bookId'] as String?) ?? '',
      bookName: (map['book_name'] as String?) ?? (map['bookName'] as String?) ?? '',
      chapter: map['chapter'] as int,
      verse: map['verse'] as int,
      verseText: (map['verse_text'] as String?) ?? (map['verseText'] as String?) ?? '',
      colorHex: (map['color_hex'] as String?) ?? (map['colorHex'] as String?) ?? '0xFF00BCD4',
      createdAt: DateTime.parse((map['created_at'] as String?) ?? (map['createdAt'] as String)),
      syncStatus: (map['sync_status'] as String?) ?? (map['syncStatus'] as String?) ?? 'pending',
    );
  }

  BibleHighlight copyWith({
    String? id,
    String? translation,
    String? bookId,
    String? bookName,
    int? chapter,
    int? verse,
    String? verseText,
    String? colorHex,
    DateTime? createdAt,
    String? syncStatus,
  }) {
    return BibleHighlight(
      id: id ?? this.id,
      translation: translation ?? this.translation,
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      chapter: chapter ?? this.chapter,
      verse: verse ?? this.verse,
      verseText: verseText ?? this.verseText,
      colorHex: colorHex ?? this.colorHex,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
