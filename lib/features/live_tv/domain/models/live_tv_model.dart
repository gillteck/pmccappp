class LiveBroadcastInfo {
  final String id;
  final String title;
  final String speaker;
  final String eventName;
  final String streamUrl;
  final int viewerCount;
  final bool isLive;
  final String startTime;
  final String description;

  const LiveBroadcastInfo({
    required this.id,
    required this.title,
    required this.speaker,
    required this.eventName,
    required this.streamUrl,
    required this.viewerCount,
    required this.isLive,
    required this.startTime,
    required this.description,
  });
}

class UpcomingLiveSchedule {
  final String id;
  final String title;
  final String date;
  final String time;
  final String speaker;
  final String thumbnail;

  const UpcomingLiveSchedule({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.speaker,
    required this.thumbnail,
  });
}
