class EventModel {
  final String id;
  final String title;
  final DateTime date;
  final String time;
  final String location;
  final String description;
  final String category;
  final String? imageUrl;

  const EventModel({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.description,
    required this.category,
    this.imageUrl,
  });
}
