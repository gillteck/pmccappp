import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/models/sermon_model.dart';

class SermonRepository {
  Future<List<Sermon>> fetchSermonsFromSupabase() async {
    try {
      final client = Supabase.instance.client;
      final List<dynamic> response = await client.from('sermons').select();
      if (response.isNotEmpty) {
        return response
            .whereType<Map<String, dynamic>>()
            .map((data) => Sermon.fromJson(data))
            .toList();
      }
    } catch (_) {
      // Fallback to local pre-seeded dataset if Supabase is offline/uninitialized
    }
    return getSermons();
  }

  List<Sermon> getSermons() {
    return const [
      Sermon(
        id: 'sermon_1',
        title: 'Walking in End-Time Revival & Anointing',
        pastor: 'Bishop Arsenio T. Ferriol',
        category: 'Deliverance',
        duration: '48:15',
        date: 'May 12, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=101',
        transcript: '''
[00:00] Welcome to our Sunday International Service. Today we examine the apostolic mandate of the 4th Watch.
[05:30] Joel 2:28 promises that in the last days, God will pour out His Spirit upon all flesh.
[14:20] Spiritual readiness requires steadfastness in prayer, holiness of lifestyle, and continuous commitment to global evangelism.
[30:00] Breakthrough comes through unshakeable faith in Jesus Christ, the Chief Cornerstone. Amen.
''',
        notes: '''
Key Points:
1. The 4th Watch signifies the final hour of darkness before the glorious dawn of Christ's return.
2. End-time revival is accompanied by signs, wonders, and unshakeable truth.
3. Every believer must put on the full armor of God (Ephesians 6:10-18).
''',
        viewCount: 18450,
        isFeatured: true,
        series: 'Apostolic End-Time Harvest',
      ),
      Sermon(
        id: 'sermon_2',
        title: 'Unshakeable Faith in Times of Trial',
        pastor: 'Pastor Emmanuel Santos',
        category: 'Faith',
        duration: '35:40',
        date: 'May 5, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=102',
        transcript: '''
[00:00] Faith is not the absence of doubt, but the victory over it through Christ.
[10:15] Hebrews 11:1 defines faith as the substance of things hoped for, the evidence of things not seen.
[22:40] Standing firm when the storm rages.
''',
        notes: '''
Key Takeaways:
- Trust God even when circumstances look bleak.
- Prayer anchors your soul in divine assurance.
''',
        viewCount: 9230,
        isFeatured: false,
        series: 'Victorious Living Series',
      ),
      Sermon(
        id: 'sermon_3',
        title: 'The Miracle Power of Divine Healing',
        pastor: 'Evangelist Grace Reyes',
        category: 'Healing',
        duration: '42:10',
        date: 'April 28, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=103',
        transcript: '''
[00:00] Jesus Christ is the same yesterday, today, and forever (Hebrews 13:8).
[12:00] By His stripes we are healed (Isaiah 53:5).
[28:15] Testimonies of miraculous healing from incurable diseases.
''',
        notes: '''
Healing Promises:
- Isaiah 53:5
- Psalm 103:3
- James 5:14-15
''',
        viewCount: 14200,
        isFeatured: false,
        series: 'Signs and Wonders',
      ),
      Sermon(
        id: 'sermon_4',
        title: 'The 4th Watch Midnight Prayer Breakthrough',
        pastor: 'Bishop Arsenio T. Ferriol',
        category: 'Prayer',
        duration: '52:00',
        date: 'April 21, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=104',
        transcript: '''
[00:00] Midnight prayer opens prison doors just as it did for Paul and Silas (Acts 16:25).
[18:30] Breaking spiritual chains through earnest intercession.
[40:10] The power of united church prayer.
''',
        notes: '''
Prayer Focus:
1. Intercession for the lost.
2. Spiritual authority over darkness.
3. Holy Ghost empowerment.
''',
        viewCount: 22100,
        isFeatured: false,
        series: 'Secrets of the 4th Watch',
      ),
      Sermon(
        id: 'sermon_5',
        title: 'Apostolic Leadership & Servant Heart',
        pastor: 'Pastor Emmanuel Santos',
        category: 'Leadership',
        duration: '38:50',
        date: 'April 14, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=105',
        transcript: '''
[00:00] True leadership in God's kingdom begins with servant hood.
[15:20] Jesus washed the disciples' feet to set an eternal model of humility.
''',
        notes: '''
Leadership Qualities:
- Integrity, Humility, Vision, Love for the Flock.
''',
        viewCount: 8120,
        isFeatured: false,
        series: 'Kingdom Leadership',
      ),
      Sermon(
        id: 'sermon_6',
        title: 'Overcoming Fear & Demonic Oppression',
        pastor: 'Evangelist Grace Reyes',
        category: 'Deliverance',
        duration: '45:30',
        date: 'April 7, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoylikes.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=106',
        transcript: '''
[00:00] For God hath not given us the spirit of fear; but of power, and of love, and of a sound mind (2 Timothy 1:7).
''',
        notes: '''
Deliverance Roadmap:
1. Repentance & Renunciation.
2. Applying the Blood of Jesus.
3. Walking in Freedom.
''',
        viewCount: 16780,
        isFeatured: false,
        series: 'Freedom in Christ',
      ),
    ];
  }
}
