class Sermon {
  final String id;
  final String title;
  final String pastor;
  final String category;
  final String duration;
  final String date;
  final String videoUrl;
  final String thumbnailUrl;
  final String transcript;
  final String notes;
  final int viewCount;
  final bool isFeatured;
  final String series;

  const Sermon({
    required this.id,
    required this.title,
    required this.pastor,
    required this.category,
    required this.duration,
    required this.date,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.transcript,
    required this.notes,
    required this.viewCount,
    this.isFeatured = false,
    required this.series,
  });

  factory Sermon.fromJson(Map<String, dynamic> json) {
    return Sermon(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      pastor: json['pastor']?.toString() ?? '',
      category: json['category']?.toString() ?? 'All',
      duration: json['duration']?.toString() ?? '00:00',
      date: json['date']?.toString() ?? '',
      videoUrl: json['video_url']?.toString() ?? json['videoUrl']?.toString() ?? '',
      thumbnailUrl: json['thumbnail_url']?.toString() ?? json['thumbnailUrl']?.toString() ?? '',
      transcript: json['transcript']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      viewCount: (json['view_count'] ?? json['viewCount']) as int? ?? 0,
      isFeatured: (json['is_featured'] ?? json['isFeatured']) as bool? ?? false,
      series: json['series']?.toString() ?? '',
    );
  }
}
