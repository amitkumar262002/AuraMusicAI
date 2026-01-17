import 'package:hive/hive.dart';
import 'dart:convert';
import '../models/track_model.dart';
import '../models/playlist_model.dart';

/// Cache Service for local data storage
class CacheService {
  static const String _tracksBox = 'tracks';
  static const String _playlistsBox = 'playlists';
  static const String _cacheBox = 'cache';

  // ═══════════════════════════════════════════════════════════════
  // TRACKS CACHE
  // ═══════════════════════════════════════════════════════════════

  /// Save track
  Future<void> saveTrack(TrackModel track) async {
    try {
      final box = await Hive.openBox(_tracksBox);
      await box.put(track.id, json.encode(track.toJson()));
    } catch (e) {
      throw CacheException('Failed to save track: $e');
    }
  }

  /// Get track by ID
  Future<TrackModel?> getTrack(String trackId) async {
    try {
      final box = await Hive.openBox(_tracksBox);
      final data = box.get(trackId);
      if (data == null) return null;
      return TrackModel.fromJson(json.decode(data));
    } catch (e) {
      return null;
    }
  }

  /// Get all tracks
  Future<List<TrackModel>> getAllTracks() async {
    try {
      final box = await Hive.openBox(_tracksBox);
      final tracks = <TrackModel>[];
      
      for (var key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          try {
            tracks.add(TrackModel.fromJson(json.decode(data)));
          } catch (e) {
            // Skip invalid tracks
          }
        }
      }
      
      return tracks;
    } catch (e) {
      return [];
    }
  }

  /// Delete track
  Future<void> deleteTrack(String trackId) async {
    try {
      final box = await Hive.openBox(_tracksBox);
      await box.delete(trackId);
    } catch (e) {
      throw CacheException('Failed to delete track: $e');
    }
  }

  /// Clear all tracks
  Future<void> clearTracks() async {
    try {
      final box = await Hive.openBox(_tracksBox);
      await box.clear();
    } catch (e) {
      throw CacheException('Failed to clear tracks: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // PLAYLISTS CACHE
  // ═══════════════════════════════════════════════════════════════

  /// Save playlist
  Future<void> savePlaylist(UserPlaylist playlist) async {
    try {
      final box = await Hive.openBox(_playlistsBox);
      await box.put(playlist.id, json.encode(playlist.toJson()));
    } catch (e) {
      throw CacheException('Failed to save playlist: $e');
    }
  }

  /// Get playlist by ID
  Future<UserPlaylist?> getPlaylist(String playlistId) async {
    try {
      final box = await Hive.openBox(_playlistsBox);
      final data = box.get(playlistId);
      if (data == null) return null;
      return UserPlaylist.fromJson(json.decode(data));
    } catch (e) {
      return null;
    }
  }

  /// Get all playlists
  Future<List<UserPlaylist>> getAllPlaylists() async {
    try {
      final box = await Hive.openBox(_playlistsBox);
      final playlists = <UserPlaylist>[];
      
      for (var key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          try {
            playlists.add(UserPlaylist.fromJson(json.decode(data)));
          } catch (e) {
            // Skip invalid playlists
          }
        }
      }
      
      return playlists;
    } catch (e) {
      return [];
    }
  }

  /// Delete playlist
  Future<void> deletePlaylist(String playlistId) async {
    try {
      final box = await Hive.openBox(_playlistsBox);
      await box.delete(playlistId);
    } catch (e) {
      throw CacheException('Failed to delete playlist: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // GENERAL CACHE
  // ═══════════════════════════════════════════════════════════════

  /// Cache data with key
  Future<void> cacheData(String key, dynamic data) async {
    try {
      final box = await Hive.openBox(_cacheBox);
      await box.put(key, json.encode(data));
    } catch (e) {
      throw CacheException('Failed to cache data: $e');
    }
  }

  /// Get cached data
  Future<dynamic> getCachedData(String key) async {
    try {
      final box = await Hive.openBox(_cacheBox);
      final data = box.get(key);
      if (data == null) return null;
      return json.decode(data);
    } catch (e) {
      return null;
    }
  }

  /// Clear cache
  Future<void> clearCache() async {
    try {
      final box = await Hive.openBox(_cacheBox);
      await box.clear();
    } catch (e) {
      throw CacheException('Failed to clear cache: $e');
    }
  }

  /// Clear all data
  Future<void> clearAllData() async {
    await clearTracks();
    await clearCache();
  }
}

/// Cache Exception
class CacheException implements Exception {
  final String message;
  CacheException(this.message);

  @override
  String toString() => 'CacheException: $message';
}
