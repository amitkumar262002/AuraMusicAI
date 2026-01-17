import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../models/track_model.dart';
import '../services/audio_service.dart';

/// Player Provider for managing playback state
class PlayerProvider extends ChangeNotifier {
  final AudioService _audioService;

  PlayerProvider(this._audioService) {
    _initializeListeners();
  }

  // ═══════════════════════════════════════════════════════════════
  // STATE
  // ═══════════════════════════════════════════════════════════════

  TrackModel? _currentTrack;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _bufferedPosition = Duration.zero;
  double _volume = 1.0;
  double _speed = 1.0;
  LoopMode _loopMode = LoopMode.off;
  String? _error;

  // Getters
  TrackModel? get currentTrack => _currentTrack;
  bool get isPlaying => _isPlaying;
  Duration get position => _position;
  Duration get duration => _duration;
  Duration get bufferedPosition => _bufferedPosition;
  double get volume => _volume;
  double get speed => _speed;
  LoopMode get loopMode => _loopMode;
  String? get error => _error;
  AudioService get service => _audioService; // Expose for JioSaavn
  
  double get progress {
    if (duration.inMilliseconds == 0) return 0.0;
    return position.inMilliseconds / duration.inMilliseconds;
  }

  String get positionText => _formatDuration(position);
  String get durationText => _formatDuration(duration);

  // ═══════════════════════════════════════════════════════════════
  // INITIALIZATION
  // ═══════════════════════════════════════════════════════════════

  void _initializeListeners() {
    _audioService.positionStream.listen((pos) {
      _position = pos;
      notifyListeners();
    });

    _audioService.durationStream.listen((dur) {
      if (dur != null) {
        _duration = dur;
        notifyListeners();
      }
    });

    _audioService.bufferedPositionStream.listen((buffered) {
      _bufferedPosition = buffered;
      notifyListeners();
    });

    _audioService.playerStateStream.listen((state) {
      _isPlaying = state.playing;
      notifyListeners();
    });
  }

  // ═══════════════════════════════════════════════════════════════
  // PLAYBACK CONTROLS
  // ═══════════════════════════════════════════════════════════════

  /// Play track
  Future<void> playTrack(TrackModel track) async {
    try {
      _error = null;
      _currentTrack = track;
      notifyListeners();
      
      await _audioService.playTrack(track);
    } catch (e) {
      _error = e.toString().replaceAll('AudioException: ', '');
      _currentTrack = null;
      notifyListeners();
      debugPrint('Error playing track: $e');
    }
  }

  /// Toggle play/pause
  Future<void> togglePlayPause() async {
    await _audioService.togglePlayPause();
  }

  /// Play
  Future<void> play() async {
    await _audioService.play();
  }

  /// Pause
  Future<void> pause() async {
    await _audioService.pause();
  }

  /// Stop
  Future<void> stop() async {
    await _audioService.stop();
    _currentTrack = null;
    notifyListeners();
  }

  /// Seek to position
  Future<void> seek(Duration position) async {
    await _audioService.seek(position);
  }

  /// Seek forward
  Future<void> seekForward() async {
    final newPosition = position + const Duration(seconds: 10);
    if (newPosition < duration) {
      await seek(newPosition);
    }
  }

  /// Seek backward
  Future<void> seekBackward() async {
    final newPosition = position - const Duration(seconds: 10);
    if (newPosition > Duration.zero) {
      await seek(newPosition);
    } else {
      await seek(Duration.zero);
    }
  }

  /// Set volume
  Future<void> setVolume(double value) async {
    _volume = value;
    await _audioService.setVolume(value);
    notifyListeners();
  }

  /// Set speed
  Future<void> setSpeed(double value) async {
    _speed = value;
    await _audioService.setSpeed(value);
    notifyListeners();
  }

  /// Set loop mode
  Future<void> setLoopMode(LoopMode mode) async {
    _loopMode = mode;
    await _audioService.setLoopMode(mode);
    notifyListeners();
  }

  /// Toggle loop
  Future<void> toggleLoop() async {
    final newMode = _loopMode == LoopMode.off ? LoopMode.one : LoopMode.off;
    await setLoopMode(newMode);
  }

  // ═══════════════════════════════════════════════════════════════
  // HELPERS
  // ═══════════════════════════════════════════════════════════════

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }
}
