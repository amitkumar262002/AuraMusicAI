import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/jiosaavn_config.dart';
import '../models/jiosaavn_models.dart';

/// JioSaavn API Service
class JioSaavnService {
  final http.Client _client = http.Client();

  // ═══════════════════════════════════════════════════════════════
  // SEARCH
  // ═══════════════════════════════════════════════════════════════

  /// Search songs
  Future<JioSaavnSearchResult> searchSongs(
    String query, {
    int limit = 20,
    int page = 1,
  }) async {
    try {
      final url = Uri.parse(
        '${JioSaavnConfig.baseUrl}${JioSaavnConfig.searchSongs}',
      ).replace(queryParameters: {
        'query': query,
        'limit': limit.toString(),
        'page': page.toString(),
      });

      final response = await _client.get(url, headers: JioSaavnConfig.getHeaders());

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return JioSaavnSearchResult.fromJson(data);
      } else {
        throw JioSaavnException('Failed to search songs: ${response.statusCode}');
      }
    } catch (e) {
      throw JioSaavnException('Error searching songs: $e');
    }
  }

  /// Search all (songs, albums, playlists)
  Future<Map<String, dynamic>> searchAll(
    String query, {
    int limit = 10,
  }) async {
    try {
      final url = Uri.parse(
        '${JioSaavnConfig.baseUrl}${JioSaavnConfig.search}',
      ).replace(queryParameters: {
        'query': query,
        'limit': limit.toString(),
      });

      final response = await _client.get(url, headers: JioSaavnConfig.getHeaders());

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw JioSaavnException('Failed to search: ${response.statusCode}');
      }
    } catch (e) {
      throw JioSaavnException('Error searching: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // SONGS
  // ═══════════════════════════════════════════════════════════════

  /// Get song details by ID
  Future<JioSaavnSong> getSong(String songId) async {
    try {
      final url = Uri.parse(
        '${JioSaavnConfig.baseUrl}${JioSaavnConfig.song}',
      ).replace(queryParameters: {
        'id': songId,
      });

      final response = await _client.get(url, headers: JioSaavnConfig.getHeaders());

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return JioSaavnSong.fromJson(data['data'] ?? data);
      } else {
        throw JioSaavnException('Failed to get song: ${response.statusCode}');
      }
    } catch (e) {
      throw JioSaavnException('Error getting song: $e');
    }
  }

  /// Get song download URL
  Future<String?> getSongDownloadUrl(String songId, {String quality = '320kbps'}) async {
    try {
      final song = await getSong(songId);
      final downloadUrl = song.downloadUrls.firstWhere(
        (url) => url.quality == quality,
        orElse: () => song.downloadUrls.isNotEmpty
            ? song.downloadUrls.last
            : const DownloadUrl(quality: '', link: ''),
      );
      return downloadUrl.link.isNotEmpty ? downloadUrl.link : null;
    } catch (e) {
      throw JioSaavnException('Error getting download URL: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // ALBUMS
  // ═══════════════════════════════════════════════════════════════

  /// Get album details
  Future<JioSaavnAlbum> getAlbum(String albumId) async {
    try {
      final url = Uri.parse(
        '${JioSaavnConfig.baseUrl}${JioSaavnConfig.album}',
      ).replace(queryParameters: {
        'id': albumId,
      });

      final response = await _client.get(url, headers: JioSaavnConfig.getHeaders());

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return JioSaavnAlbum.fromJson(data['data'] ?? data);
      } else {
        throw JioSaavnException('Failed to get album: ${response.statusCode}');
      }
    } catch (e) {
      throw JioSaavnException('Error getting album: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // PLAYLISTS
  // ═══════════════════════════════════════════════════════════════

  /// Get playlist details
  Future<JioSaavnPlaylist> getPlaylist(String playlistId) async {
    try {
      final url = Uri.parse(
        '${JioSaavnConfig.baseUrl}${JioSaavnConfig.playlist}',
      ).replace(queryParameters: {
        'id': playlistId,
      });

      final response = await _client.get(url, headers: JioSaavnConfig.getHeaders());

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return JioSaavnPlaylist.fromJson(data['data'] ?? data);
      } else {
        throw JioSaavnException('Failed to get playlist: ${response.statusCode}');
      }
    } catch (e) {
      throw JioSaavnException('Error getting playlist: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // TRENDING & RECOMMENDATIONS
  // ═══════════════════════════════════════════════════════════════

  /// Get trending songs
  Future<JioSaavnSearchResult> getTrendingSongs({int limit = 20}) async {
    // Search for popular Bollywood/Hindi songs as trending
    return searchSongs('trending', limit: limit);
  }

  /// Get songs by genre
  Future<JioSaavnSearchResult> getSongsByGenre(String genre, {int limit = 20}) async {
    return searchSongs(genre, limit: limit);
  }

  /// Get latest songs
  Future<JioSaavnSearchResult> getLatestSongs({int limit = 20}) async {
    return searchSongs('latest', limit: limit);
  }

  // ═══════════════════════════════════════════════════════════════
  // LYRICS
  // ═══════════════════════════════════════════════════════════════

  /// Get song lyrics
  Future<String?> getLyrics(String songId) async {
    try {
      final url = Uri.parse(
        '${JioSaavnConfig.baseUrl}${JioSaavnConfig.lyrics}',
      ).replace(queryParameters: {
        'id': songId,
      });

      final response = await _client.get(url, headers: JioSaavnConfig.getHeaders());

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['data']?['lyrics'] ?? data['lyrics'];
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // CLEANUP
  // ═══════════════════════════════════════════════════════════════

  void dispose() {
    _client.close();
  }
}

/// JioSaavn Exception
class JioSaavnException implements Exception {
  final String message;
  JioSaavnException(this.message);

  @override
  String toString() => 'JioSaavnException: $message';
}
