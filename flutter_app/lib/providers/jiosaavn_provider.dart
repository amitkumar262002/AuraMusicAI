import 'package:flutter/material.dart';
import '../models/jiosaavn_models.dart';
import '../services/jiosaavn_service.dart';

/// JioSaavn Music Provider
class JioSaavnProvider extends ChangeNotifier {
  final JioSaavnService _service;

  JioSaavnProvider(this._service) {
    loadTrendingSongs();
  }

  // ═══════════════════════════════════════════════════════════════
  // STATE
  // ═══════════════════════════════════════════════════════════════

  List<JioSaavnSong> _trendingSongs = [];
  List<JioSaavnSong> _searchResults = [];
  List<JioSaavnSong> _favorites = [];
  bool _isLoading = false;
  bool _isSearching = false;
  String? _error;
  String _lastQuery = '';

  // Getters
  List<JioSaavnSong> get trendingSongs => _trendingSongs;
  List<JioSaavnSong> get searchResults => _searchResults;
  List<JioSaavnSong> get favorites => _favorites;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String? get error => _error;
  String get lastQuery => _lastQuery;

  // ═══════════════════════════════════════════════════════════════
  // TRENDING & DISCOVERY
  // ═══════════════════════════════════════════════════════════════

  /// Load trending songs
  Future<void> loadTrendingSongs() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final result = await _service.getTrendingSongs(limit: 30);
      _trendingSongs = result.songs;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load latest songs
  Future<void> loadLatestSongs() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final result = await _service.getLatestSongs(limit: 30);
      _trendingSongs = result.songs;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load songs by genre
  Future<void> loadByGenre(String genre) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final result = await _service.getSongsByGenre(genre, limit: 30);
      _searchResults = result.songs;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // SEARCH
  // ═══════════════════════════════════════════════════════════════

  /// Search songs
  Future<void> searchSongs(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      _lastQuery = '';
      notifyListeners();
      return;
    }

    try {
      _isSearching = true;
      _error = null;
      _lastQuery = query;
      notifyListeners();

      final result = await _service.searchSongs(query, limit: 30);
      _searchResults = result.songs;

      _isSearching = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isSearching = false;
      notifyListeners();
    }
  }

  /// Clear search
  void clearSearch() {
    _searchResults = [];
    _lastQuery = '';
    _error = null;
    notifyListeners();
  }

  // ═══════════════════════════════════════════════════════════════
  // FAVORITES
  // ═══════════════════════════════════════════════════════════════

  /// Toggle favorite
  void toggleFavorite(JioSaavnSong song) {
    final index = _favorites.indexWhere((s) => s.id == song.id);
    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(song);
    }
    notifyListeners();
  }

  /// Check if song is favorite
  bool isFavorite(String songId) {
    return _favorites.any((s) => s.id == songId);
  }

  // ═══════════════════════════════════════════════════════════════
  // SONG DETAILS
  // ═══════════════════════════════════════════════════════════════

  /// Get song download URL
  Future<String?> getSongUrl(String songId) async {
    try {
      return await _service.getSongDownloadUrl(songId);
    } catch (e) {
      debugPrint('Error getting song URL: $e');
      return null;
    }
  }

  /// Get lyrics
  Future<String?> getLyrics(String songId) async {
    try {
      return await _service.getLyrics(songId);
    } catch (e) {
      debugPrint('Error getting lyrics: $e');
      return null;
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // HELPERS
  // ═══════════════════════════════════════════════════════════════

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Refresh all
  Future<void> refresh() async {
    await loadTrendingSongs();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }
}
