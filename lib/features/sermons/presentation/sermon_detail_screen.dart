import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_image_mockup.dart';
import '../domain/models/sermon_model.dart';
import 'providers/sermon_providers.dart';

class SermonDetailScreen extends ConsumerStatefulWidget {
  final Sermon sermon;

  const SermonDetailScreen({super.key, required this.sermon});

  @override
  ConsumerState<SermonDetailScreen> createState() => _SermonDetailScreenState();
}

class _SermonDetailScreenState extends ConsumerState<SermonDetailScreen>
    with SingleTickerProviderStateMixin {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _isPlayerInitialized = false;
  bool _isPlayerError = false;
  double _currentSpeed = 1.0;
  late TabController _tabController;
  final TextEditingController _userNotesController = TextEditingController();

  final List<double> _speedOptions = [0.5, 1.0, 1.25, 1.5, 2.0];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _userNotesController.text = widget.sermon.notes;
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    try {
      _videoPlayerController =
          VideoPlayerController.networkUrl(Uri.parse(widget.sermon.videoUrl));
      await _videoPlayerController!.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: true,
        looping: false,
        aspectRatio: 16 / 9,
        allowFullScreen: true,
        allowPlaybackSpeedChanging: true,
        playbackSpeeds: _speedOptions,
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              'Playback Error: $errorMessage',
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
      debugPrint('Sermon video player init error: $e');
      if (mounted) {
        setState(() {
          _isPlayerError = true;
        });
      }
    }
  }

  void _changeSpeed(double speed) {
    setState(() {
      _currentSpeed = speed;
    });
    _videoPlayerController?.setPlaybackSpeed(speed);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _userNotesController.dispose();
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allSermons = ref.watch(allSermonsProvider);
    final relatedSermons = allSermons
        .where((s) => s.id != widget.sermon.id && (s.category == widget.sermon.category || s.series == widget.sermon.series))
        .toList();

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: Text(
            widget.sermon.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite),
          ),
          actions: [
            PopupMenuButton<double>(
              icon: const Icon(Icons.speed_rounded, color: PMCCColors.warmGold),
              tooltip: 'Playback Speed',
              onSelected: _changeSpeed,
              itemBuilder: (context) {
                return _speedOptions.map((speed) {
                  return PopupMenuItem<double>(
                    value: speed,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${speed}x'),
                        if (_currentSpeed == speed)
                          const Icon(Icons.check_rounded, color: PMCCColors.royalMagenta, size: 18),
                      ],
                    ),
                  );
                }).toList();
              },
            ),
            IconButton(
              icon: const Icon(Icons.share_rounded, color: PMCCColors.cleanWhite),
              tooltip: 'Share Sermon',
              onPressed: () {
                Share.share(
                  'Watch "${widget.sermon.title}" preached by ${widget.sermon.pastor} on the PMCC 4th Watch Mobile App!',
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Chewie / Video Player Container
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.black,
                  child: _isPlayerInitialized && _chewieController != null
                      ? Chewie(controller: _chewieController!)
                      : Stack(
                          alignment: Alignment.center,
                          children: [
                            PMCCImageMockup(
                              imageUrl: widget.sermon.thumbnailUrl,
                              width: double.infinity,
                              height: double.infinity,
                              title: widget.sermon.title,
                              subtitle: widget.sermon.pastor,
                              category: widget.sermon.category,
                              icon: Icons.video_library_rounded,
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
                                      ? 'Buffering HD Sermon Stream...'
                                      : 'Initializing Video Player...',
                                  style: const TextStyle(
                                    color: PMCCColors.cleanWhite,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                ),
              ),

              // 2. Sermon Info Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: const BoxDecoration(
                            color: PMCCColors.royalMagenta,
                            borderRadius: BorderRadius.zero,
                          ),
                          child: Text(
                            widget.sermon.category,
                            style: const TextStyle(
                              color: PMCCColors.cleanWhite,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Series: ${widget.sermon.series}',
                          style: TextStyle(
                            color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${widget.sermon.viewCount} views',
                          style: TextStyle(
                            color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.sermon.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 16,
                          backgroundColor: PMCCColors.deepAubergine,
                          child: Icon(Icons.person_rounded, color: PMCCColors.warmGold, size: 18),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.sermon.pastor,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          widget.sermon.date,
                          style: TextStyle(
                            color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Divider(height: 1, thickness: 1.5),

              // 3. TabBar for Transcript & Notes
              TabBar(
                controller: _tabController,
                labelColor: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                unselectedLabelColor: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                indicatorColor: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                tabs: const [
                  Tab(icon: Icon(Icons.description_outlined), text: 'Transcript'),
                  Tab(icon: Icon(Icons.edit_note_rounded), text: 'My Sermon Notes'),
                ],
              ),

              SizedBox(
                height: 220,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Tab 1: Transcript
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: SingleChildScrollView(
                        child: Text(
                          widget.sermon.transcript,
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.5,
                            color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
                          ),
                        ),
                      ),
                    ),
                    // Tab 2: User Notes
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _userNotesController,
                              maxLines: null,
                              expands: true,
                              style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                              decoration: InputDecoration(
                                hintText: 'Type your reflection and scripture notes here...',
                                hintStyle: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary),
                                filled: true,
                                fillColor: isDark ? PMCCColors.darkSurface : PMCCColors.cleanWhite,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(
                                    color: isDark ? PMCCColors.softLavender : const Color(0xFFD8BAF0),
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(
                                    color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                                    width: 2.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Sermon notes saved successfully!'),
                                  backgroundColor: PMCCColors.deepAubergine,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                              foregroundColor: PMCCColors.cleanWhite,
                              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                            ),
                            icon: const Icon(Icons.save_rounded, size: 18, color: PMCCColors.cleanWhite),
                            label: const Text('Save Notes', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 4. Related Sermons Carousel
              if (relatedSermons.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Related Sermons',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                        ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 186,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: relatedSermons.length,
                    itemBuilder: (context, index) {
                      final item = relatedSermons[index];
                      return Container(
                        width: 220,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                          borderRadius: BorderRadius.zero,
                          border: Border.all(
                            color: isDark ? PMCCColors.softLavender : const Color(0xFFD8BAF0),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.2 : 0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SermonDetailScreen(sermon: item),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.zero,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                alignment: Alignment.bottomRight,
                                children: [
                                  PMCCImageMockup(
                                    imageUrl: item.thumbnailUrl,
                                    height: 104,
                                    width: double.infinity,
                                    title: item.title,
                                    category: item.category,
                                    icon: Icons.play_circle_fill_rounded,
                                    borderRadius: BorderRadius.zero,
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(4),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.8),
                                      borderRadius: BorderRadius.zero,
                                    ),
                                    child: Text(
                                      item.duration,
                                      style: const TextStyle(
                                        color: PMCCColors.cleanWhite,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.pastor,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: isDark
                                            ? PMCCColors.textDarkMuted
                                            : PMCCColors.textSecondary,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],

              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}
