class ReadingHistory {
  final String id;
  final String bookId;
  final String bookName;
  final int chapter;
  final double scrollPosition;
  final DateTime readAt;

  const ReadingHistory({
    required this.id,
    required this.bookId,
    required this.bookName,
    required this.chapter,
    this.scrollPosition = 0.0,
    required this.readAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'book_id': bookId,
      'book_name': bookName,
      'chapter': chapter,
      'scroll_position': scrollPosition,
      'last_read_at': readAt.toIso8601String(),
      // Backwards compatibility keys
      'bookId': bookId,
      'bookName': bookName,
      'readAt': readAt.toIso8601String(),
    };
  }

  factory ReadingHistory.fromMap(Map<String, dynamic> map) {
    final dateStr = (map['last_read_at'] as String?) ?? (map['readAt'] as String);
    return ReadingHistory(
      id: map['id'] as String,
      bookId: (map['book_id'] as String?) ?? (map['bookId'] as String?) ?? '',
      bookName: (map['book_name'] as String?) ?? (map['bookName'] as String?) ?? '',
      chapter: map['chapter'] as int,
      scrollPosition: ((map['scroll_position'] as num?) ?? 0.0).toDouble(),
      readAt: DateTime.parse(dateStr),
    );
  }

  ReadingHistory copyWith({
    String? id,
    String? bookId,
    String? bookName,
    int? chapter,
    double? scrollPosition,
    DateTime? readAt,
  }) {
    return ReadingHistory(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      bookName: bookName ?? this.bookName,
      chapter: chapter ?? this.chapter,
      scrollPosition: scrollPosition ?? this.scrollPosition,
      readAt: readAt ?? this.readAt,
    );
  }
}
