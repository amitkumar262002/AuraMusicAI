import 'package:just_audio/just_audio.dart';
import '../models/track_model.dart';

/// Audio Service for music playback
class AudioService {
  final AudioPlayer _player = AudioPlayer();
  
  AudioPlayer get player => _player;

  // ═══════════════════════════════════════════════════════════════
  // PLAYBACK CONTROLS
  // ═══════════════════════════════════════════════════════════════

  /// Play track from URL
  Future<void> playTrack(TrackModel track) async {
    try {
      final url = track.downloadUrl;
      
      // Validate URL
      if (url == null || url.isEmpty) {
        throw AudioException('Track URL not available. Please generate a track first.');
      }
      
      // Validate URL format
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        throw AudioException('Invalid track URL format');
      }

      // Stop current playback before starting new track
      await _player.stop();
      
      // Set and play new URL
      await _player.setUrl(url);
      await _player.play();
    } catch (e) {
      // Reset player on error
      await _player.stop();
      throw AudioException('Failed to play track: $e');
    }
  }

  /// Play from URL directly
  Future<void> playFromUrl(String url) async {
    try {
      // Validate URL
      if (url.isEmpty) {
        throw AudioException('URL is empty');
      }
      
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        throw AudioException('Invalid URL format');
      }

      // Stop current playback
      await _player.stop();
      
      await _player.setUrl(url);
      await _player.play();
    } catch (e) {
      await _player.stop();
      throw AudioException('Failed to play from URL: $e');
    }
  }

  /// Play JioSaavn song
  Future<void> playJioSaavnSong(String songUrl) async {
    try {
      if (songUrl.isEmpty) {
        throw AudioException('Song URL not available');
      }

      // Stop current playback
      await _player.stop();
      
      await _player.setUrl(songUrl);
      await _player.play();
    } catch (e) {
      await _player.stop();
      throw AudioException('Failed to play song: $e');
    }
  }

  /// Toggle play/pause
  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
  }

  /// Play
  Future<void> play() async {
    await _player.play();
  }

  /// Pause
  Future<void> pause() async {
    await _player.pause();
  }

  /// Stop
  Future<void> stop() async {
    await _player.stop();
  }

  /// Seek to position
  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }

  /// Set volume (0.0 - 1.0)
  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
  }

  /// Set speed (0.5 - 2.0)
  Future<void> setSpeed(double speed) async {
    await _player.setSpeed(speed.clamp(0.5, 2.0));
  }

  /// Set loop mode
  Future<void> setLoopMode(LoopMode mode) async {
    await _player.setLoopMode(mode);
  }

  // ═══════════════════════════════════════════════════════════════
  // GETTERS
  // ═══════════════════════════════════════════════════════════════

  /// Is playing
  bool get isPlaying => _player.playing;

  /// Current position  
  Stream<Duration> get positionStream => _player.positionStream;

  /// Duration stream
  Stream<Duration?> get durationStream => _player.durationStream;

  /// Buffered position stream
  Stream<Duration> get bufferedPositionStream => _player.bufferedPositionStream;

  /// Player state stream
  Stream<PlayerState> get playerStateStream => _player.playerStateStream;

  /// Current position
  Duration get position => _player.position;

  /// Duration
  Duration? get duration => _player.duration;

  /// Volume (0.0 - 1.0)
  double get volume => _player.volume;

  /// Speed
  double get speed => _player.speed;

  /// Loop mode
  LoopMode get loopMode => _player.loopMode;

  // ═══════════════════════════════════════════════════════════════
  // CLEANUP
  // ═══════════════════════════════════════════════════════════════

  /// Dispose player
  Future<void> dispose() async {
    await _player.dispose();
  }
}

/// Audio Exception
class AudioException implements Exception {
  final String message;
  AudioException(this.message);

  @override
  String toString() => 'AudioException: $message';
}
