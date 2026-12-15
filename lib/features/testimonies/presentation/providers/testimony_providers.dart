import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/testimony_model.dart';

final selectedTestimonyCategoryProvider = StateProvider<String>((ref) => 'All');

final testimoniesListProvider = Provider<List<TestimonyModel>>((ref) {
  final now = DateTime.now();
  return [
    TestimonyModel(
      id: 'test_1',
      author: 'Sis. Maria Santos',
      location: 'Manila, Philippines',
      title: 'Instant Divine Healing from Advanced Medical Condition',
      story:
          'During the Friday Overnight Power Service, Apostle prayed over the sick. I had been suffering from chronic pain for over two years. When hands were laid, I felt a wave of divine warmth go through my body. The doctors conducted new tests on Monday and confirmed complete, supernatural recovery! Glory to Jesus Christ!',
      category: 'Healing',
      date: now.subtract(const Duration(days: 2)),
      isFeatured: true,
      imageUrl: 'https://images.unsplash.com/photo-1438232992991-995b7058bbb3',
    ),
    TestimonyModel(
      id: 'test_2',
      author: 'Bro. David Kigozi',
      location: 'Kampala, Uganda',
      title: 'Financial Breakthrough & Miraculous Business Restoration',
      story:
          'After joining the Midweek Prayer & Deliverance service and obeying God\'s word on tithing faithfully, a business contract that had been stalled for 3 years was unexpectedly approved within 48 hours!',
      category: 'Financial',
      date: now.subtract(const Duration(days: 5)),
      isFeatured: false,
    ),
    TestimonyModel(
      id: 'test_3',
      author: 'Sis. Rebecca Akello',
      location: 'Entebbe, Uganda',
      title: 'Restoration of Broken Family & Marriage',
      story:
          'My husband and I were separated for over a year and facing divorce. Through continuous intercession on the 4th Watch Prayer Wall, God touched my husband\'s heart. Today we are reconciled and glorifying God together.',
      category: 'Family',
      date: now.subtract(const Duration(days: 9)),
      isFeatured: false,
    ),
    TestimonyModel(
      id: 'test_4',
      author: 'Bro. Samuel Mukasa',
      location: 'Mbarara, Uganda',
      title: 'Miraculous Deliverance from Depression and Addiction',
      story:
          'I was bound by addictions for over 10 years and had lost all hope. When I attended the 4th Watch Crusade, the power of the Holy Spirit broke every yoke. I am completely delivered, peaceful, and joyfully serving God.',
      category: 'Deliverance',
      date: now.subtract(const Duration(days: 14)),
      isFeatured: false,
    ),
  ];
});

final featuredTestimonyProvider = Provider<TestimonyModel?>((ref) {
  final testimonies = ref.watch(testimoniesListProvider);
  for (final t in testimonies) {
    if (t.isFeatured) return t;
  }
  return testimonies.isNotEmpty ? testimonies.first : null;
});

final testimonySearchQueryProvider = StateProvider<String>((ref) => '');

final filteredTestimoniesProvider = Provider<List<TestimonyModel>>((ref) {
  final category = ref.watch(selectedTestimonyCategoryProvider);
  final query = ref.watch(testimonySearchQueryProvider).toLowerCase().trim();
  final testimonies = ref.watch(testimoniesListProvider);

  return testimonies.where((t) {
    final matchesCategory = category == 'All' || t.category == category;
    final matchesQuery = query.isEmpty ||
        t.title.toLowerCase().contains(query) ||
        t.story.toLowerCase().contains(query) ||
        t.author.toLowerCase().contains(query) ||
        t.location.toLowerCase().contains(query);
    return matchesCategory && matchesQuery;
  }).toList();
});
