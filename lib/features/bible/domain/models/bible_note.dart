class BibleNote {
  final String id;
  final String translation;
  final String bookId;
  final String bookName;
  final int chapter;
  final int verse;
  final String verseText;
  final String noteText;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String syncStatus;

  BibleNote({
    required this.id,
    this.translation = 'KJV',
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    this.verseText = '',
    required this.noteText,
    required this.createdAt,
    DateTime? updatedAt,
    this.syncStatus = 'pending',
  }) : updatedAt = updatedAt ?? createdAt;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'translation': translation,
      'book_id': bookId,
      'book_name': bookName,
      'chapter': chapter,
      'verse': verse,
      'verse_text': verseText,
      'note_text': noteText,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'sync_status': syncStatus,
      // Backwards compatibility keys
      'bookId': bookId,
      'bookName': bookName,
      'verseText': verseText,
      'noteText': noteText,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'syncStatus': syncStatus,
    };
  }

  factory BibleNote.fromMap(Map<String, dynamic> map) {
    final createdStr = (map['created_at'] as String?) ?? (map['createdAt'] as String);
    final updatedStr = (map['updated_at'] as String?) ?? (map['updatedAt'] as String?) ?? createdStr;

    return BibleNote(
      id: map['id'] as String,
      translation: (map['translation'] as String?) ?? 'KJV',
      bookId: (map['book_id'] as String?) ?? (map['bookId'] as String?) ?? '',
      bookName: (map['book_name'] as String?) ?? (map['bookName'] as String?) ?? '',
      chapter: map['chapter'] as int,
      verse: map['verse'] as int,
      verseText: (map['verse_text'] as String?) ?? (map['verseText'] as String?) ?? '',
      noteText: (map['note_text'] as String?) ?? (map['noteText'] as String?) ?? '',
      createdAt: DateTime.parse(createdStr),
      updatedAt: DateTime.parse(updatedStr),
      syncStatus: (map['sync_status'] as String?) ?? (map['syncStatus'] as String?) ?? 'pending',
    );
  }

  BibleNote copyWith({
    String? id,
    String? translation,
    String? bookId,
    String? bookName,
    int? chapter,
    int? verse,
    String? verseText,
    String? noteText,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? syncStatus,
  }) {
    return BibleNote(
      id: id ?? this.id,
      translation: translation ?? this.translation,
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      chapter: chapter ?? this.chapter,
      verse: verse ?? this.verse,
      verseText: verseText ?? this.verseText,
      noteText: noteText ?? this.noteText,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
