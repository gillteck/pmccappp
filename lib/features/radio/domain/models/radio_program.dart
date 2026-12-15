class RadioProgram {
  final String id;
  final String title;
  final String presenter;
  final String timeSlot;
  final String dayOfWeek;
  final String description;
  final bool isLive;
  final String bannerUrl;
  final String streamUrl;

  const RadioProgram({
    required this.id,
    required this.title,
    required this.presenter,
    required this.timeSlot,
    required this.dayOfWeek,
    required this.description,
    this.isLive = false,
    this.bannerUrl = '',
    this.streamUrl = '',
  });
}

class RadioState {
  final bool isPlaying;
  final bool isBuffering;
  final RadioProgram currentProgram;
  final double volume;
  final int? sleepTimerMinutes;
  final int remainingSleepTimerSeconds;
  final String? errorMessage;

  const RadioState({
    required this.isPlaying,
    required this.isBuffering,
    required this.currentProgram,
    this.volume = 1.0,
    this.sleepTimerMinutes,
    this.remainingSleepTimerSeconds = 0,
    this.errorMessage,
  });

  RadioState copyWith({
    bool? isPlaying,
    bool? isBuffering,
    RadioProgram? currentProgram,
    double? volume,
    int? sleepTimerMinutes,
    int? remainingSleepTimerSeconds,
    String? errorMessage,
  }) {
    return RadioState(
      isPlaying: isPlaying ?? this.isPlaying,
      isBuffering: isBuffering ?? this.isBuffering,
      currentProgram: currentProgram ?? this.currentProgram,
      volume: volume ?? this.volume,
      sleepTimerMinutes: sleepTimerMinutes ?? this.sleepTimerMinutes,
      remainingSleepTimerSeconds: remainingSleepTimerSeconds ?? this.remainingSleepTimerSeconds,
      errorMessage: errorMessage,
    );
  }
}
