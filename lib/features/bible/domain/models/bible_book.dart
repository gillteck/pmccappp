class BibleBook {
  final String id;
  final int number;
  final String name;
  final String abbreviation;
  final String testament; // 'OT' or 'NT'
  final int totalChapters;
  final String category;

  const BibleBook({
    required this.id,
    required this.number,
    required this.name,
    required this.abbreviation,
    required this.testament,
    required this.totalChapters,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'number': number,
      'name': name,
      'abbreviation': abbreviation,
      'testament': testament,
      'totalChapters': totalChapters,
      'category': category,
    };
  }

  factory BibleBook.fromMap(Map<String, dynamic> map) {
    return BibleBook(
      id: map['id'] as String,
      number: map['number'] as int,
      name: map['name'] as String,
      abbreviation: map['abbreviation'] as String,
      testament: map['testament'] as String,
      totalChapters: map['totalChapters'] as int,
      category: map['category'] as String,
    );
  }
}
