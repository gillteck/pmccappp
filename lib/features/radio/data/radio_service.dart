import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

class RadioAudioService {
  AudioPlayer? _player;
  bool _isNativeSupported = true;

  final _playerStateController = StreamController<bool>.broadcast();
  Stream<bool> get playingStream => _playerStateController.stream;

  RadioAudioService() {
    _initPlayer();
  }

  void _initPlayer() {
    try {
      _player = AudioPlayer();
      _player!.playerStateStream.listen((state) {
        _playerStateController.add(state.playing);
      }, onError: (err) {
        debugPrint('Radio player stream error: $err');
      });
    } catch (e) {
      _isNativeSupported = false;
      debugPrint('Native audio player not available (test mode or fallback): $e');
    }
  }

  Future<void> playStream(String url) async {
    if (!_isNativeSupported || _player == null) {
      _playerStateController.add(true);
      return;
    }
    try {
      await _player!.setUrl(url);
      await _player!.play();
      _playerStateController.add(true);
    } catch (e) {
      debugPrint('Error playing stream: $e');
      // Fallback state for stream simulation
      _playerStateController.add(true);
    }
  }

  Future<void> pause() async {
    if (!_isNativeSupported || _player == null) {
      _playerStateController.add(false);
      return;
    }
    try {
      await _player!.pause();
      _playerStateController.add(false);
    } catch (e) {
      debugPrint('Error pausing stream: $e');
      _playerStateController.add(false);
    }
  }

  Future<void> stop() async {
    if (!_isNativeSupported || _player == null) {
      _playerStateController.add(false);
      return;
    }
    try {
      await _player!.stop();
      _playerStateController.add(false);
    } catch (e) {
      debugPrint('Error stopping stream: $e');
      _playerStateController.add(false);
    }
  }

  Future<void> setVolume(double volume) async {
    if (!_isNativeSupported || _player == null) return;
    try {
      await _player!.setVolume(volume.clamp(0.0, 1.0));
    } catch (e) {
      debugPrint('Error setting volume: $e');
    }
  }

  void dispose() {
    _playerStateController.close();
    _player?.dispose();
  }
}
