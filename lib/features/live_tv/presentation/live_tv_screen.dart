import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import 'providers/live_tv_providers.dart';

class LiveTvScreen extends ConsumerStatefulWidget {
  const LiveTvScreen({super.key});

  @override
  ConsumerState<LiveTvScreen> createState() => _LiveTvScreenState();
}

class _LiveTvScreenState extends ConsumerState<LiveTvScreen> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _isPlayerInitialized = false;
  bool _isPlayerError = false;

  @override
  void initState() {
    super.initState();
    _initVideoPlayer();
  }

  Future<void> _initVideoPlayer() async {
    final streamUrl = ref.read(liveTvStreamUrlProvider);
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(streamUrl));
      await _videoPlayerController!.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: true,
        looping: true,
        isLive: true,
        aspectRatio: 16 / 9,
        allowFullScreen: true,
        allowPlaybackSpeedChanging: false,
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              'Live Stream Buffering: $errorMessage',
              style: const TextStyle(color: PMCCColors.cleanWhite),
            ),
          );
        },
      );
      if (mounted) {
        setState(() {
          _isPlayerInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Video player init error: $e');
      if (mounted) {
        setState(() {
          _isPlayerError = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final broadcast = ref.watch(currentLiveBroadcastProvider);
    final upcomingList = ref.watch(upcomingScheduleProvider);
    final isLiveActive = ref.watch(isLiveTvActiveProvider);

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Row(
            children: [
              Icon(Icons.live_tv_rounded, color: PMCCColors.warmGold),
              SizedBox(width: 8),
              Text('PMCC Live TV', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(
                isLiveActive ? Icons.sensors_rounded : Icons.sensors_off_rounded,
                color: isLiveActive ? PMCCColors.red : PMCCColors.softLavender,
              ),
              tooltip: isLiveActive ? 'Simulate Offline' : 'Simulate Live Stream',
              onPressed: () {
                ref.read(isLiveTvActiveProvider.notifier).state = !isLiveActive;
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Video Player Container / Fallback
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.black,
                  child: isLiveActive
                      ? (_isPlayerInitialized && _chewieController != null
                          ? Chewie(controller: _chewieController!)
                          : Stack(
                              alignment: Alignment.center,
                              children: [
                                const PMCCImageMockup(
                                  imageUrl: 'https://picsum.photos/800/450?random=1',
                                  width: double.infinity,
                                  height: double.infinity,
                                  icon: Icons.live_tv_rounded,
                                  borderRadius: BorderRadius.zero,
                                ),
                                Container(color: Colors.black.withValues(alpha: 0.5)),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const CircularProgressIndicator(color: PMCCColors.warmGold),
                                    const SizedBox(height: 12),
                                    Text(
                                      _isPlayerError
                                          ? 'Connecting to PMCC Live TV Server...'
                                          : 'Loading HD Broadcast Stream...',
                                      style: const TextStyle(
                                        color: PMCCColors.cleanWhite,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ))
                      : Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                            ),
                            const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.tv_off_rounded,
                                  size: 56,
                                  color: PMCCColors.warmGold,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'PMCC Live TV is Currently Offline',
                                  style: TextStyle(
                                    color: PMCCColors.cleanWhite,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 32.0),
                                  child: Text(
                                    'Tune in during scheduled service hours or browse the Sermon Library archive below.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: PMCCColors.softLavender,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                ),
              ),

              // 2. Dynamic Status Bar (LIVE Badge & Viewers)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: PMCCColors.deepAubergine,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isLiveActive ? PMCCColors.red : PMCCColors.softLavender.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.zero,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: isLiveActive ? PMCCColors.cleanWhite : Colors.grey,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isLiveActive ? 'LIVE BROADCAST' : 'OFFLINE',
                            style: const TextStyle(
                              color: PMCCColors.cleanWhite,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (isLiveActive)
                      const Row(
                        children: [
                          Icon(Icons.remove_red_eye_rounded,
                              color: PMCCColors.warmGold, size: 16),
                          SizedBox(width: 4),
                          Text(
                            '1,248 Watching Live',
                            style: TextStyle(
                              color: PMCCColors.softLavender,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.share_rounded, color: PMCCColors.warmGold),
                      tooltip: 'Share Live Broadcast',
                      onPressed: () {
                        Share.share(
                          'Watch PMCC 4th Watch Live TV: ${broadcast.title} with ${broadcast.speaker}.\nTune in now on the PMCC App!',
                        );
                      },
                    ),
                  ],
                ),
              ),

              // 3. Fallback Banner for Offline States
              if (!isLiveActive)
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: PMCCColors.royalMagenta.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.zero,
                    border: Border.all(color: PMCCColors.softLavender, width: 1.5),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.schedule_rounded, color: PMCCColors.warmGold, size: 28),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Next Live Service Broadcast',
                              style: TextStyle(
                                color: PMCCColors.cleanWhite,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Sunday Celebration Service • 9:00 AM PST',
                              style: TextStyle(
                                color: PMCCColors.softLavender,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              // 4. Current Broadcast Details Card
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  color: PMCCColors.darkCard,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                    side: BorderSide(color: PMCCColors.softLavender, width: 1.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'SUNDAY WORSHIP & HEALING SERVICE',
                          style: TextStyle(
                            color: PMCCColors.warmGold,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          broadcast.title,
                          style: const TextStyle(
                            color: PMCCColors.cleanWhite,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const CircleAvatar(
                              radius: 14,
                              backgroundColor: PMCCColors.deepAubergine,
                              child: Icon(Icons.person_rounded,
                                  color: PMCCColors.warmGold, size: 16),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              broadcast.speaker,
                              style: const TextStyle(
                                color: PMCCColors.warmGold,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              broadcast.startTime,
                              style: const TextStyle(
                                color: PMCCColors.softLavender,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const Divider(color: PMCCColors.softLavender, height: 24, thickness: 1.5),
                        Text(
                          broadcast.description,
                          style: const TextStyle(
                            color: PMCCColors.softLavender,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 5. Upcoming Live Broadcast Schedule Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Upcoming Live Broadcasts',
                      style: TextStyle(
                        color: PMCCColors.cleanWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: upcomingList.length,
                      itemBuilder: (context, index) {
                        final item = upcomingList[index];
                        return Card(
                          color: PMCCColors.darkCard,
                          margin: const EdgeInsets.only(bottom: 14),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                            side: BorderSide(color: PMCCColors.softLavender, width: 1.5),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.zero,
                              child: Container(
                                width: 60,
                                height: 60,
                                color: PMCCColors.deepAubergine,
                                child: const Icon(
                                  Icons.event_available_rounded,
                                  color: PMCCColors.warmGold,
                                  size: 30,
                                ),
                              ),
                            ),
                            title: Text(
                              item.title,
                              style: const TextStyle(
                                color: PMCCColors.cleanWhite,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(
                                  '${item.speaker} • ${item.date}',
                                  style: const TextStyle(
                                      color: PMCCColors.softLavender, fontSize: 12),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  '9:00 AM PST',
                                  style: TextStyle(
                                    color: PMCCColors.warmGold,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.notifications_active_outlined,
                                  color: PMCCColors.warmGold),
                              tooltip: 'Set Reminder',
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Reminder set for ${item.title}'),
                                    backgroundColor: PMCCColors.deepAubergine,
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}
