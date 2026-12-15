import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/event_model.dart';

final eventsListProvider = Provider<List<EventModel>>((ref) {
  final now = DateTime.now();
  return [
    EventModel(
      id: 'ev_1',
      title: 'Global 4th Watch Prayer & Fasting Summit',
      date: now.add(const Duration(days: 3)),
      time: '6:00 AM - 12:00 PM',
      location: 'PMCC International Cathedral & Live Stream',
      description:
          'Uniting saints worldwide in prayer for end-time revival, divine protection, and global salvation of souls under the leadership of Apostle Daniel Emaasit Osuret.',
      category: 'Summit',
      imageUrl: 'https://images.unsplash.com/photo-1438232992991-995b7058bbb3',
      isPast: false,
    ),
    EventModel(
      id: 'ev_2',
      title: 'International Youth & Leadership Conference',
      date: now.add(const Duration(days: 10)),
      time: '9:00 AM - 5:00 PM',
      location: 'Main Auditorium, Kampala HQ',
      description:
          'Empowering the next generation of Christian leaders to stand firm in holy conviction, apostolic doctrine, and active evangelism.',
      category: 'Conference',
      imageUrl: 'https://images.unsplash.com/photo-1519834785169-98be25ec3f84',
      isPast: false,
    ),
    EventModel(
      id: 'ev_3',
      title: 'Annual Harvest & Thanksgiving Celebration',
      date: now.add(const Duration(days: 25)),
      time: '10:00 AM - 2:00 PM',
      location: 'PMCC Worship Sanctuary',
      description:
          'A glorious Sunday celebration giving thanks for God\'s faithfulness, miracles, and abundance throughout the year.',
      category: 'Celebration',
      imageUrl: 'https://images.unsplash.com/photo-1499209974431-9dac3ada00d7',
      isPast: false,
    ),
    EventModel(
      id: 'ev_4',
      title: 'Midyear Ministers & Workers Retreat',
      date: now.subtract(const Duration(days: 14)),
      time: '8:00 AM - 4:00 PM',
      location: 'Mount Zion Prayer Mountain',
      description:
          'A spiritual refreshing retreat for all church workers, leaders, and intercessors focused on spiritual renewal and prayer.',
      category: 'Retreat',
      isPast: true,
    ),
    EventModel(
      id: 'ev_5',
      title: 'National Easter Crusade & Miracle Service',
      date: now.subtract(const Duration(days: 45)),
      time: '5:00 PM - 9:00 PM',
      location: 'City Sports Grounds',
      description:
          'An unforgettable night of miracles, divine healing, and deliverance with thousands giving their lives to Jesus Christ.',
      category: 'Crusade',
      isPast: true,
    ),
  ];
});

final upcomingEventsListProvider = Provider<List<EventModel>>((ref) {
  final events = ref.watch(eventsListProvider);
  return events.where((e) => !e.isPast).toList();
});

final pastEventsListProvider = Provider<List<EventModel>>((ref) {
  final events = ref.watch(eventsListProvider);
  return events.where((e) => e.isPast).toList();
});
