class DevotionModel {
  final String id;
  final String title;
  final String scriptureRef;
  final String scriptureText;
  final String content;
  final String closingPrayer;
  final String author;
  final DateTime date;
  final String? imageUrl;

  const DevotionModel({
    required this.id,
    required this.title,
    required this.scriptureRef,
    required this.scriptureText,
    required this.content,
    required this.closingPrayer,
    this.author = 'Apostle Daniel Emaasit Osuret',
    required this.date,
    this.imageUrl,
  });
}
