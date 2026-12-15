class EventModel {
  final String id;
  final String title;
  final DateTime date;
  final String time;
  final String location;
  final String description;
  final String category;
  final String? imageUrl;
  final bool isPast;

  const EventModel({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.description,
    required this.category,
    this.imageUrl,
    this.isPast = false,
  });

  String get posterUrl => imageUrl ?? '';
}
