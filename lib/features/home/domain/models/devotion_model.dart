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
    this.closingPrayer = 'Lord Heavenly Father, grant us spiritual alertness and grace to walk worthily of Your call. In Jesus\' mighty name, Amen.',
    required this.author,
    required this.date,
    this.imageUrl,
  });
}
