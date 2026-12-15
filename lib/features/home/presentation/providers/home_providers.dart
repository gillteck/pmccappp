import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/devotion_model.dart';
import '../../domain/models/sermon_model.dart';
import '../../domain/models/event_model.dart';
import '../../domain/models/testimony_model.dart';

class ServiceSchedule {
  final String title;
  final String dayTime;
  final String description;
  final bool isNext;

  const ServiceSchedule({
    required this.title,
    required this.dayTime,
    required this.description,
    this.isNext = false,
  });
}

class VerseOfTheDay {
  final String reference;
  final String text;
  final String translation;

  const VerseOfTheDay({
    required this.reference,
    required this.text,
    this.translation = 'KJV',
  });
}

// Loading / Shimmer State Provider
final homeLoadingProvider = StateProvider<bool>((ref) => false);

// Verse of the Day Provider
final verseOfTheDayProvider = Provider<VerseOfTheDay>((ref) {
  return const VerseOfTheDay(
    reference: 'Matthew 24:42',
    text: 'Watch therefore: for ye know not what hour your Lord doth come.',
    translation: 'KJV',
  );
});

// Service Schedules Provider (Verified PMCC times)
final serviceSchedulesProvider = Provider<List<ServiceSchedule>>((ref) {
  return const [
    ServiceSchedule(
      title: 'Sunday Celebration Service',
      dayTime: 'Every Sunday at 9:00 AM',
      description: 'Worship, Word, and Divine Encounter with Apostle Arsenio T. Ferriol.',
      isNext: true,
    ),
    ServiceSchedule(
      title: 'Midweek Prayer & Deliverance',
      dayTime: 'Every Wednesday at 5:00 PM',
      description: 'Unlocking breakthrough and spiritual restoration through fervent prayer.',
    ),
    ServiceSchedule(
      title: 'Friday Overnight Power Service',
      dayTime: 'Every Friday at 10:00 PM',
      description: 'Night of miracles, healing, and spiritual empowerment.',
    ),
  ];
});

// Today's Devotion Provider
final todayDevotionProvider = Provider<DevotionModel>((ref) {
  return DevotionModel(
    id: 'dev_01',
    title: 'The Readiness of the Faithful Watchman',
    scriptureRef: 'Luke 12:37',
    scriptureText: 'Blessed are those servants, whom the lord when he cometh shall find watching.',
    content: 'In the end times, the call to watchfulness is paramount for every believer. Walking in divine purpose requires spiritual alertness, steady prayer, and unyielding faith in God\'s promises. Today, examine your heart and maintain your oil lamp burning bright as we await our Lord\'s return.',
    author: 'Apostle Arsenio T. Ferriol',
    date: DateTime.now(),
  );
});

// Featured Sermons Provider
final featuredSermonsProvider = Provider<List<SermonModel>>((ref) {
  return const [
    SermonModel(
      id: 'sermon_1',
      title: 'Walking in End-Time Revival & Anointing',
      speaker: 'Apostle Arsenio T. Ferriol',
      date: 'Sunday Worship',
      duration: '45 mins',
      thumbnailUrl: 'https://images.unsplash.com/photo-1438232992991-995b7058bbb3',
      videoUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      isLive: true,
      category: 'Sunday Celebration',
    ),
    SermonModel(
      id: 'sermon_2',
      title: 'Overcoming Spiritual Warfare Through Prayer',
      speaker: 'Bishop Jonathan S. Ferriol',
      date: 'Midweek Service',
      duration: '38 mins',
      thumbnailUrl: 'https://images.unsplash.com/photo-1499209974431-9dac3ada00d7',
      videoUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      category: 'Deliverance',
    ),
    SermonModel(
      id: 'sermon_3',
      title: 'The Great Commission in the 4th Watch',
      speaker: 'Pastor Samuel Ferriol',
      date: 'International Convention',
      duration: '52 mins',
      thumbnailUrl: 'https://images.unsplash.com/photo-1519834785169-98be25ec3f84',
      videoUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      category: 'Missions',
    ),
  ];
});

// Upcoming Events Provider
final upcomingEventsProvider = Provider<List<EventModel>>((ref) {
  return [
    EventModel(
      id: 'ev_1',
      title: 'Global 4th Watch Prayer & Fasting Summit',
      date: DateTime.now().add(const Duration(days: 3)),
      time: '6:00 AM - 12:00 PM',
      location: 'PMCC International Cathedral & Online',
      description: 'Uniting saints worldwide in prayer for revival, divine protection, and salvation of souls.',
      category: 'Summit',
    ),
    EventModel(
      id: 'ev_2',
      title: 'International Youth & Leadership Conference',
      date: DateTime.now().add(const Duration(days: 10)),
      time: '9:00 AM - 5:00 PM',
      location: 'Main Auditorium',
      description: 'Empowering the next generation of Christian leaders to stand firm and ignite end-time evangelism.',
      category: 'Conference',
    ),
  ];
});

// Miracle Testimonies Provider
final miracleTestimoniesProvider = Provider<List<TestimonyModel>>((ref) {
  return [
    TestimonyModel(
      id: 'test_1',
      author: 'Sis. Maria Santos',
      location: 'Manila, Philippines',
      title: 'Instant Divine Healing from Stage 3 Illness',
      story: 'During the Friday Overnight Power Service, the Pastor prayed over the sick. I felt a surge of warmth and praise God, my medical reports now confirm 100% complete healing!',
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TestimonyModel(
      id: 'test_2',
      author: 'Bro. David Chen',
      location: 'California, USA',
      title: 'Financial Breakthrough & Miraculous Job Provision',
      story: 'After joining the Midweek Prayer & Deliverance service and obeying God\'s command in tithing, a miraculous door opened with a dream job offer beyond what I asked for!',
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];
});
