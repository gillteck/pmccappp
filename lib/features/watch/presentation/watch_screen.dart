import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../live_tv/presentation/live_tv_screen.dart';
import '../../radio/presentation/web_radio_screen.dart';
import '../../sermons/presentation/sermon_library_screen.dart';

class WatchScreen extends ConsumerStatefulWidget {
  const WatchScreen({super.key});

  @override
  ConsumerState<WatchScreen> createState() => _WatchScreenState();
}

class _WatchScreenState extends ConsumerState<WatchScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Watch & Listen Hub'),
          bottom: TabBar(
            controller: _tabController,
            labelColor: PMCCColors.goldenYellow,
            unselectedLabelColor: PMCCColors.pureWhite.withValues(alpha: 0.7),
            indicatorColor: PMCCColors.goldenYellow,
            indicatorWeight: 3,
            tabs: const [
              Tab(
                icon: Icon(Icons.live_tv_rounded, size: 20),
                text: 'Live TV',
              ),
              Tab(
                icon: Icon(Icons.radio_rounded, size: 20),
                text: 'Web Radio',
              ),
              Tab(
                icon: Icon(Icons.video_library_rounded, size: 20),
                text: 'Sermons',
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            LiveTvScreen(),
            WebRadioScreen(),
            SermonLibraryScreen(),
          ],
        ),
      ),
    );
  }
}
