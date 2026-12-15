class TestimonyModel {
  final String id;
  final String author;
  final String location;
  final String title;
  final String story;
  final String category;
  final DateTime date;
  final bool isFeatured;
  final String? imageUrl;

  const TestimonyModel({
    required this.id,
    required this.author,
    required this.location,
    required this.title,
    required this.story,
    required this.category,
    required this.date,
    this.isFeatured = false,
    this.imageUrl,
  });
}
