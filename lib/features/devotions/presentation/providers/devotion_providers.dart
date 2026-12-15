import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/devotion_model.dart';

final selectedDevotionDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

final devotionsListProvider = Provider<List<DevotionModel>>((ref) {
  final now = DateTime.now();
  return [
    DevotionModel(
      id: 'dev_01',
      title: 'The Readiness of the Faithful Watchman',
      scriptureRef: 'Luke 12:37',
      scriptureText:
          'Blessed are those servants, whom the lord when he cometh shall find watching.',
      content:
          'In the end times, the call to watchfulness is paramount for every believer. Walking in divine purpose requires spiritual alertness, steady prayer, and unyielding faith in God\'s promises. Today, examine your heart and maintain your oil lamp burning bright as we await our Lord\'s return. Do not be weighed down by worldly cares, but clothe yourself with praise, holiness, and zeal for lost souls.',
      closingPrayer:
          'Heavenly Father, awaken my spirit today. Strengthen my heart to remain steadfast on the watchtower, burning with holy passion and love for Your kingdom. Amen.',
      author: 'Apostle Daniel Emaasit Osuret',
      date: now,
    ),
    DevotionModel(
      id: 'dev_02',
      title: 'Unwavering Faith in the Storms of Life',
      scriptureRef: 'Hebrews 11:1',
      scriptureText:
          'Now faith is the substance of things hoped for, the evidence of things not seen.',
      content:
          'True faith does not depend on favorable circumstances. When trials rage, the Watchman looks beyond the horizon of fear to the unshakable truth of God\'s Word. God is working behind the scenes for your good.',
      closingPrayer:
          'Lord God Almighty, increase my faith. Anchor my soul in Your unfailing Promises, knowing that You are my shield and exceeding great reward. Amen.',
      author: 'Apostle Daniel Emaasit Osuret',
      date: now.subtract(const Duration(days: 1)),
    ),
    DevotionModel(
      id: 'dev_03',
      title: 'The Power of Prevailing Prayer',
      scriptureRef: 'James 5:16',
      scriptureText:
          'The effectual fervent prayer of a righteous man availeth much.',
      content:
          'Fervent prayer shifts spiritual atmospheres, breaks demonic strongholds, and releases divine healing. As 4th Watch intercessors, our prayers are not empty words but spiritual weapons powered by the Holy Spirit.',
      closingPrayer:
          'Father in Heaven, baptize my prayer life with holy fire. Teach me to intercede with power and persistence until total breakthrough comes. Amen.',
      author: 'Apostle Daniel Emaasit Osuret',
      date: now.subtract(const Duration(days: 2)),
    ),
    DevotionModel(
      id: 'dev_04',
      title: 'Walking in Holiness and Divine Purpose',
      scriptureRef: '1 Peter 1:15-16',
      scriptureText:
          'But as he which hath called you is holy, so be ye holy in all manner of conversation.',
      content:
          'Holiness is not a burden; it is our highest honor as blood-bought children of God. When we consecrate ourselves, the presence and glory of God rest upon our lives without measure.',
      closingPrayer:
          'Holy Spirit, cleanse my thought life and direct my path. Set me apart for Your honorable use and keep me blameless until Christ\'s appearing. Amen.',
      author: 'Apostle Daniel Emaasit Osuret',
      date: now.subtract(const Duration(days: 3)),
    ),
    DevotionModel(
      id: 'dev_05',
      title: 'The Great Commission in the 4th Watch',
      scriptureRef: 'Mark 16:15',
      scriptureText:
          'Go ye into all the world, and preach the gospel to every creature.',
      content:
          'We live in the midnight watch of world history. Harvest fields are ripe for salvation. Let us go forth with courage, preaching the Gospel of Jesus Christ with signs and wonders following.',
      closingPrayer:
          'Lord Jesus, send me as an ambassador of Your light. Grant me boldness to declare Your truth and bring many sons and daughters into Your glory. Amen.',
      author: 'Apostle Daniel Emaasit Osuret',
      date: now.subtract(const Duration(days: 4)),
    ),
  ];
});

final currentDevotionProvider = Provider<DevotionModel>((ref) {
  final selectedDate = ref.watch(selectedDevotionDateProvider);
  final devotions = ref.watch(devotionsListProvider);

  for (final dev in devotions) {
    if (dev.date.year == selectedDate.year &&
        dev.date.month == selectedDate.month &&
        dev.date.day == selectedDate.day) {
      return dev;
    }
  }
  return devotions.first;
});
