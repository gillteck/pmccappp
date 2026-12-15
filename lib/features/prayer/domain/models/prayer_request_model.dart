class PrayerRequestModel {
  final String id;
  final String title;
  final String category;
  final String requestText; // maps to DB `body` column
  final bool isAnonymous;
  final int prayedCount;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String syncStatus; // 'pending', 'synced', 'failed'
  final String authorName;
  final bool hasUserPrayed;

  PrayerRequestModel({
    required this.id,
    String? title,
    required this.category,
    required this.requestText,
    this.isAnonymous = false,
    this.prayedCount = 0,
    required this.createdAt,
    DateTime? updatedAt,
    this.syncStatus = 'pending',
    this.authorName = 'Anonymous Watchman',
    this.hasUserPrayed = false,
  })  : title = title ?? (requestText.length > 30 ? '${requestText.substring(0, 30)}...' : requestText),
        updatedAt = updatedAt ?? createdAt;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'body': requestText,
      'is_anonymous': isAnonymous ? 1 : 0,
      'prayed_count': prayedCount,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'sync_status': syncStatus,
      'author_name': authorName,
      'has_user_prayed': hasUserPrayed ? 1 : 0,
      // Backwards compatibility
      'requestText': requestText,
      'isAnonymous': isAnonymous,
      'prayedCount': prayedCount,
      'createdAt': createdAt.toIso8601String(),
      'authorName': authorName,
      'hasUserPrayed': hasUserPrayed,
    };
  }

  factory PrayerRequestModel.fromMap(Map<String, dynamic> map) {
    final createdStr = (map['created_at'] as String?) ?? (map['createdAt'] as String?);
    final updatedStr = (map['updated_at'] as String?) ?? createdStr;
    final bodyText = (map['body'] as String?) ?? (map['requestText'] as String?) ?? '';

    return PrayerRequestModel(
      id: map['id'] as String,
      title: (map['title'] as String?) ?? (bodyText.length > 30 ? '${bodyText.substring(0, 30)}...' : bodyText),
      category: (map['category'] as String?) ?? 'General',
      requestText: bodyText,
      isAnonymous: (map['is_anonymous'] == 1) || (map['isAnonymous'] == true),
      prayedCount: (map['prayed_count'] as int?) ?? (map['prayedCount'] as int?) ?? 0,
      createdAt: createdStr != null ? DateTime.parse(createdStr) : DateTime.now(),
      updatedAt: updatedStr != null ? DateTime.parse(updatedStr) : DateTime.now(),
      syncStatus: (map['sync_status'] as String?) ?? 'pending',
      authorName: (map['author_name'] as String?) ?? (map['authorName'] as String?) ?? 'Anonymous Watchman',
      hasUserPrayed: (map['has_user_prayed'] == 1) || (map['hasUserPrayed'] == true),
    );
  }

  PrayerRequestModel copyWith({
    String? id,
    String? title,
    String? category,
    String? requestText,
    bool? isAnonymous,
    int? prayedCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? syncStatus,
    String? authorName,
    bool? hasUserPrayed,
  }) {
    return PrayerRequestModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      requestText: requestText ?? this.requestText,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      prayedCount: prayedCount ?? this.prayedCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      authorName: authorName ?? this.authorName,
      hasUserPrayed: hasUserPrayed ?? this.hasUserPrayed,
    );
  }
}
