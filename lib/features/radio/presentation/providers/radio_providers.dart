import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/radio_program.dart';
import '../../data/radio_service.dart';

final radioServiceProvider = Provider<RadioAudioService>((ref) {
  final service = RadioAudioService();
  ref.onDispose(() => service.dispose());
  return service;
});

const defaultRadioProgram = RadioProgram(
  id: 'radio_live_1',
  title: '24/7 Voice of Truth Web Radio',
  presenter: 'Bishop Arsenio T. Ferriol & PMCC Global Ministry',
  timeSlot: '24 Hours Live Broadcast',
  dayOfWeek: 'Everyday',
  description: 'Spiritual uplifting songs, anointed preached word of God, and real-time testimony hours broadcasting worldwide.',
  isLive: true,
  streamUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
);

final weeklyScheduleProvider = Provider<List<RadioProgram>>((ref) {
  return const [
    RadioProgram(
      id: 'sch_1',
      title: 'Dawn Watch Prayer & Praise',
      presenter: 'Pastor Emmanuel Santos',
      timeSlot: '05:00 AM - 07:00 AM',
      dayOfWeek: 'Monday - Saturday',
      description: 'Start your day with powerful intercession and morning worship.',
      streamUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    ),
    RadioProgram(
      id: 'sch_2',
      title: 'The Preached Word Hour',
      presenter: 'Bishop Arsenio T. Ferriol',
      timeSlot: '09:00 AM - 11:00 AM',
      dayOfWeek: 'Daily',
      description: 'Anointed sermon series on end-time salvation and spiritual readiness.',
      streamUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    ),
    RadioProgram(
      id: 'sch_3',
      title: 'Midday Deliverance & Healing',
      presenter: 'Evangelist Grace Reyes',
      timeSlot: '12:00 PM - 02:00 PM',
      dayOfWeek: 'Monday - Friday',
      description: 'Live prayer line and testimonies of divine healing.',
      streamUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    ),
    RadioProgram(
      id: 'sch_4',
      title: 'Youth 4th Watch Gospel Heat',
      presenter: 'Youth Ministry Team',
      timeSlot: '04:00 PM - 06:00 PM',
      dayOfWeek: 'Saturday',
      description: 'Contemporary Christian music, youth devotionals, and talk shows.',
      streamUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3',
    ),
    RadioProgram(
      id: 'sch_5',
      title: 'Night Vigil Worship & Word',
      presenter: 'PMCC Pastoral Team',
      timeSlot: '09:00 PM - 11:00 PM',
      dayOfWeek: 'Daily',
      description: 'Deep evening worship, scripture meditation, and midnight blessing.',
      streamUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3',
    ),
  ];
});

class RadioNotifier extends StateNotifier<RadioState> {
  final RadioAudioService _audioService;
  Timer? _sleepTimer;

  RadioNotifier(this._audioService)
      : super(const RadioState(
          isPlaying: false,
          isBuffering: false,
          currentProgram: defaultRadioProgram,
          volume: 1.0,
        ));

  Future<void> togglePlayPause() async {
    if (state.isPlaying) {
      await _audioService.pause();
      state = state.copyWith(isPlaying: false);
    } else {
      state = state.copyWith(isBuffering: true);
      await _audioService.playStream(state.currentProgram.streamUrl);
      state = state.copyWith(isPlaying: true, isBuffering: false);
    }
  }

  void setVolume(double vol) {
    _audioService.setVolume(vol);
    state = state.copyWith(volume: vol);
  }

  void setSleepTimer(int? minutes) {
    _sleepTimer?.cancel();
    if (minutes == null || minutes <= 0) {
      state = state.copyWith(sleepTimerMinutes: null, remainingSleepTimerSeconds: 0);
      return;
    }

    final totalSeconds = minutes * 60;
    state = state.copyWith(
      sleepTimerMinutes: minutes,
      remainingSleepTimerSeconds: totalSeconds,
    );

    _sleepTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.remainingSleepTimerSeconds <= 1) {
        timer.cancel();
        _audioService.pause();
        state = state.copyWith(
          isPlaying: false,
          sleepTimerMinutes: null,
          remainingSleepTimerSeconds: 0,
        );
      } else {
        state = state.copyWith(
          remainingSleepTimerSeconds: state.remainingSleepTimerSeconds - 1,
        );
      }
    });
  }

  void selectProgram(RadioProgram program) {
    state = state.copyWith(currentProgram: program);
    if (state.isPlaying) {
      _audioService.playStream(program.streamUrl);
    }
  }

  @override
  void dispose() {
    _sleepTimer?.cancel();
    super.dispose();
  }
}

final radioStateProvider = StateNotifierProvider<RadioNotifier, RadioState>((ref) {
  final service = ref.watch(radioServiceProvider);
  return RadioNotifier(service);
});

final radioAudioProvider = radioStateProvider;

// Controls mini player visibility (can be dismissed or minimized)
final isMiniPlayerDismissedProvider = StateProvider<bool>((ref) => false);
