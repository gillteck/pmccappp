import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/pmcc_colors.dart';
import '../../shared/widgets/mini_player.dart';
import '../../shared/widgets/pmcc_app_background.dart';
import '../../shared/widgets/pmcc_drawer.dart';
import '../home/presentation/home_screen.dart';
import '../bible/presentation/bible_screen.dart';
import '../watch/presentation/watch_screen.dart';
import '../prayer/presentation/prayer_screen.dart';
import '../more/presentation/more_screen.dart';

// Riverpod Provider for Active Tab Index
final activeTabProvider = StateProvider<int>((ref) => 0);

// Riverpod Provider for Live Broadcast Status
final isLiveBroadcastProvider = StateProvider<bool>((ref) => true);

class MainShellScreen extends ConsumerWidget {
  const MainShellScreen({super.key});

  static const List<Widget> _pages = [
    HomeScreen(),
    BibleScreen(),
    WatchScreen(),
    PrayerScreen(),
    MoreScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeIndex = ref.watch(activeTabProvider);
    final isLive = ref.watch(isLiveBroadcastProvider);

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        drawer: const PMCCDrawer(),
        body: SafeArea(
          top: false, // Pages handle their own app bars / top spacing
          child: IndexedStack(
            index: activeIndex,
            children: _pages,
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MiniPlayerWidget(),
            NavigationBarTheme(
              data: NavigationBarThemeData(
                backgroundColor: const Color(0xEE240A3C),
              indicatorColor: PMCCColors.royalMagenta,
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                final isSelected = states.contains(WidgetState.selected);
                return TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? PMCCColors.warmGold
                      : PMCCColors.cleanWhite.withValues(alpha: 0.7),
                );
              }),
              iconTheme: WidgetStateProperty.resolveWith((states) {
                final isSelected = states.contains(WidgetState.selected);
                return IconThemeData(
                  size: 24,
                  color: isSelected
                      ? PMCCColors.warmGold
                      : PMCCColors.cleanWhite.withValues(alpha: 0.7),
                );
              }),
            ),
            child: NavigationBar(
              selectedIndex: activeIndex,
              onDestinationSelected: (index) {
                ref.read(activeTabProvider.notifier).state = index;
              },
              elevation: 8,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book_rounded),
                  label: 'Bible',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: isLive,
                    backgroundColor: PMCCColors.red,
                    label: const Text(
                      'LIVE',
                      style: TextStyle(
                        color: PMCCColors.cleanWhite,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Icon(Icons.ondemand_video_outlined),
                  ),
                  selectedIcon: Badge(
                    isLabelVisible: isLive,
                    backgroundColor: PMCCColors.red,
                    label: const Text(
                      'LIVE',
                      style: TextStyle(
                        color: PMCCColors.cleanWhite,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Icon(Icons.ondemand_video_rounded),
                  ),
                  label: 'Watch',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.volunteer_activism_outlined),
                  selectedIcon: Icon(Icons.volunteer_activism_rounded),
                  label: 'Prayer',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.grid_view_outlined),
                  selectedIcon: Icon(Icons.grid_view_rounded),
                  label: 'More',
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}
