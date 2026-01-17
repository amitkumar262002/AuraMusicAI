import 'package:flutter/material.dart';
import '../models/track_model.dart';
import '../services/mubert_service.dart';
import '../services/cache_service.dart';

/// Track Provider for managing track state
class TrackProvider extends ChangeNotifier {
  final MubertService _mubertService;
  final CacheService _cacheService;

  TrackProvider(this._mubertService, this._cacheService) {
    _loadCachedTracks();
  }

  // ═══════════════════════════════════════════════════════════════
  // STATE
  // ═══════════════════════════════════════════════════════════════

  List<TrackModel> _tracks = [];
  List<TrackModel> _recentTracks = [];
  bool _isLoading = false;
  bool _isGenerating = false;
  String? _error;
  TrackModel? _currentGeneratingTrack;

  // Getters
  List<TrackModel> get tracks => _tracks;
  List<TrackModel> get recentTracks => _recentTracks;
  bool get isLoading => _isLoading;
  bool get isGenerating => _isGenerating;
  String? get error => _error;
  TrackModel? get currentGeneratingTrack => _currentGeneratingTrack;

  // ═══════════════════════════════════════════════════════════════
  // TRACK GENERATION
  // ═══════════════════════════════════════════════════════════════

  /// Generate track from text prompt
  Future<TrackModel?> generateFromText({
    required String prompt,
    required int duration,
    int? bitrate,
    String? format,
    String? intensity,
    String? mode,
  }) async {
    try {
      _isGenerating = true;
      _error = null;
      notifyListeners();

      final track = await _mubertService.generateFromText(
        prompt: prompt,
        duration: duration,
        bitrate: bitrate,
        format: format,
        intensity: intensity,
        mode: mode,
      );

      _currentGeneratingTrack = track;
      notifyListeners();

      // Poll for completion
      final completedTrack = await _pollTrackCompletion(track.id);
      
      if (completedTrack != null) {
        await _addTrack(completedTrack);
      }

      _isGenerating = false;
      _currentGeneratingTrack = null;
      notifyListeners();

      return completedTrack;
    } catch (e) {
      _error = e.toString();
      _isGenerating = false;
      _currentGeneratingTrack = null;
      notifyListeners();
      return null;
    }
  }

  /// Generate track from channel
  Future<TrackModel?> generateFromChannel({
    required String playlistIndex,
    required int duration,
    int? bpm,
    String? key,
    int? bitrate,
    String? format,
    String? intensity,
    String? mode,
  }) async {
    try {
      _isGenerating = true;
      _error = null;
      notifyListeners();

      final track = await _mubertService.generateFromChannel(
        playlistIndex: playlistIndex,
        duration: duration,
        bpm: bpm,
        key: key,
        bitrate: bitrate,
        format: format,
        intensity: intensity,
        mode: mode,
      );

      _currentGeneratingTrack = track;
      notifyListeners();

      // Poll for completion
      final completedTrack = await _pollTrackCompletion(track.id);
      
      if (completedTrack != null) {
        await _addTrack(completedTrack);
      }

      _isGenerating = false;
      _currentGeneratingTrack = null;
      notifyListeners();

      return completedTrack;
    } catch (e) {
      _error = e.toString();
      _isGenerating = false;
      _currentGeneratingTrack = null;
      notifyListeners();
      return null;
    }
  }

  /// Poll track status until completion
  Future<TrackModel?> _pollTrackCompletion(String trackId) async {
    const maxAttempts = 60; // 3 minutes max (60 * 3 seconds)
    int attempts = 0;

    while (attempts < maxAttempts) {
      await Future.delayed(const Duration(seconds: 3));
      
      try {
        final track = await _mubertService.getTrackStatus(trackId);
        _currentGeneratingTrack = track;
        notifyListeners();

        if (track.isReady) {
          return track;
        } else if (track.isFailed) {
          throw Exception('Track generation failed');
        }
      } catch (e) {
        // Continue polling on error
      }

      attempts++;
    }

    throw Exception('Track generation timeout');
  }

  // ═══════════════════════════════════════════════════════════════
  // TRACK MANAGEMENT
  // ═══════════════════════════════════════════════════════════════

  /// Load all tracks
  Future<void> loadTracks({int limit = 20, int offset = 0}) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _mubertService.getTracks(
        limit: limit,
        offset: offset,
      );

      _tracks = response.data;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add track to list
  Future<void> _addTrack(TrackModel track) async {
    _tracks.insert(0, track);
    _recentTracks.insert(0, track);
    if (_recentTracks.length > 10) {
      _recentTracks = _recentTracks.sublist(0, 10);
    }
    await _cacheService.saveTrack(track);
    notifyListeners();
  }

  /// Load cached tracks
  Future<void> _loadCachedTracks() async {
    try {
      final cached = await _cacheService.getAllTracks();
      _tracks = cached;
      _recentTracks = cached.take(10).toList();
      notifyListeners();
    } catch (e) {
      // Ignore cache errors
    }
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
