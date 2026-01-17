import 'package:flutter/material.dart';
import '../models/playlist_model.dart';
import '../services/mubert_service.dart';
import '../services/cache_service.dart';

/// Playlist Provider for managing playlists
class PlaylistProvider extends ChangeNotifier {
  final MubertService _mubertService;
  final CacheService _cacheService;

  PlaylistProvider(this._mubertService, this._cacheService) {
    _loadPlaylists();
  }

  // ═══════════════════════════════════════════════════════════════
  // STATE
  // ═══════════════════════════════════════════════════════════════

  List<PlaylistChannelModel> _channels = [];
  List<UserPlaylist> _userPlaylists = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<PlaylistChannelModel> get channels => _channels;
  List<UserPlaylist> get userPlaylists => _userPlaylists;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Get channels by category
  Map<String, List<PlaylistChannelModel>> get channelsByCategory {
    final map = <String, List<PlaylistChannelModel>>{};
    for (final channel in _channels) {
      map.putIfAbsent(channel.category, () => []).add(channel);
    }
    return map;
  }

  /// Get all categories
  List<String> get categories {
    return _channels.map((c) => c.category).toSet().toList()..sort();
  }

  // ═══════════════════════════════════════════════════════════════
  // CHANNELS
  // ═══════════════════════════════════════════════════════════════

  /// Load playlists/channels from Mubert
  Future<void> _loadPlaylists() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _mubertService.getPlaylists();
      _channels = response.data;
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Refresh playlists
  Future<void> refreshPlaylists() async {
    await _loadPlaylists();
  }

  // ═══════════════════════════════════════════════════════════════
  // USER PLAYLISTS
  // ═══════════════════════════════════════════════════════════════

  /// Load user playlists from cache
  Future<void> loadUserPlaylists() async {
    try {
      final playlists = await _cacheService.getAllPlaylists();
      _userPlaylists = playlists;
      notifyListeners();
    } catch (e) {
      // Ignore errors
    }
  }

  /// Create new playlist
  Future<void> createPlaylist({
    required String name,
    String? description,
    String? coverUrl,
  }) async {
    try {
      final playlist = UserPlaylist(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        description: description,
        coverUrl: coverUrl,
        trackIds: [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _cacheService.savePlaylist(playlist);
      _userPlaylists.add(playlist);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Add track to playlist
  Future<void> addTrackToPlaylist(String playlistId, String trackId) async {
    try {
      final playlist = _userPlaylists.firstWhere((p) => p.id == playlistId);
      
      if (!playlist.trackIds.contains(trackId)) {
        final updated = playlist.copyWith(
          trackIds: [...playlist.trackIds, trackId],
          updatedAt: DateTime.now(),
        );

        await _cacheService.savePlaylist(updated);
        
        final index = _userPlaylists.indexWhere((p) => p.id == playlistId);
        _userPlaylists[index] = updated;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Remove track from playlist
  Future<void> removeTrackFromPlaylist(String playlistId, String trackId) async {
    try {
      final playlist = _userPlaylists.firstWhere((p) => p.id == playlistId);
      
      final updated = playlist.copyWith(
        trackIds: playlist.trackIds.where((id) => id != trackId).toList(),
        updatedAt: DateTime.now(),
      );

      await _cacheService.savePlaylist(updated);
      
      final index = _userPlaylists.indexWhere((p) => p.id == playlistId);
      _userPlaylists[index] = updated;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Delete playlist
  Future<void> deletePlaylist(String playlistId) async {
    try {
      await _cacheService.deletePlaylist(playlistId);
      _userPlaylists.removeWhere((p) => p.id == playlistId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Toggle favorite
  Future<void> toggleFavorite(String playlistId) async {
    try {
      final playlist = _userPlaylists.firstWhere((p) => p.id == playlistId);
      
      final updated = playlist.copyWith(
        isFavorite: !playlist.isFavorite,
        updatedAt: DateTime.now(),
      );

      await _cacheService.savePlaylist(updated);
      
      final index = _userPlaylists.indexWhere((p) => p.id == playlistId);
      _userPlaylists[index] = updated;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
