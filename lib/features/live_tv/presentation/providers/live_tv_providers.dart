import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/live_tv_model.dart';

final liveTvStreamUrlProvider = Provider<String>((ref) {
  return 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';
});

final currentLiveBroadcastProvider = Provider<LiveBroadcastInfo>((ref) {
  return const LiveBroadcastInfo(
    id: 'live_tv_main',
    title: 'The Great End-Time Harvest & Spiritual Readiness',
    speaker: 'Bishop Arsenio T. Ferriol',
    eventName: 'PMCC 4th Watch Sunday International Service',
    streamUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    viewerCount: 14892,
    isLive: true,
    startTime: 'Started at 9:00 AM PST',
    description: 'Join thousands of believers across the globe in power-packed worship, prophetic word, and miraculous deliverance ministered by the Apostle of the 4th Watch.',
  );
});

final upcomingScheduleProvider = Provider<List<UpcomingLiveSchedule>>((ref) {
  return const [
    UpcomingLiveSchedule(
      id: 'up_1',
      title: 'Midweek Power & Deliverance Revival',
      date: 'This Wednesday',
      time: '05:00 PM PST',
      speaker: 'Pastor Emmanuel Santos',
      thumbnail: 'https://picsum.photos/300/180?random=10',
    ),
    UpcomingLiveSchedule(
      id: 'up_2',
      title: 'Friday Overnight Anointing & Fasting Service',
      date: 'This Friday',
      time: '10:00 PM PST',
      speaker: 'Evangelist Grace Reyes',
      thumbnail: 'https://picsum.photos/300/180?random=11',
    ),
    UpcomingLiveSchedule(
      id: 'up_3',
      title: 'Global 4th Watch International Youth Summit',
      date: 'Next Saturday',
      time: '02:00 PM PST',
      speaker: 'Bishop Arsenio T. Ferriol',
      thumbnail: 'https://picsum.photos/300/180?random=12',
    ),
  ];
});

// State provider to simulate live vs offline broadcast state
final isLiveTvActiveProvider = StateProvider<bool>((ref) => true);
