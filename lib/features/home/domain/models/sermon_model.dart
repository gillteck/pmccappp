class SermonModel {
  final String id;
  final String title;
  final String speaker;
  final String date;
  final String duration;
  final String thumbnailUrl;
  final String videoUrl;
  final bool isLive;
  final String category;

  const SermonModel({
    required this.id,
    required this.title,
    required this.speaker,
    required this.date,
    required this.duration,
    required this.thumbnailUrl,
    required this.videoUrl,
    this.isLive = false,
    required this.category,
  });
}
