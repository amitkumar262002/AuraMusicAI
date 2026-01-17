import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/mubert_config.dart';
import '../models/track_model.dart';
import '../models/playlist_model.dart';
import '../models/generation_request.dart';

/// Mubert AI Music API Service
class MubertService {
  final http.Client _client = http.Client();

  // ═══════════════════════════════════════════════════════════════
  // PLAYLIST & CHANNELS
  // ═══════════════════════════════════════════════════════════════

  /// Get all available playlists/channels
  Future<PlaylistResponse> getPlaylists() async {
    try {
      final url = Uri.parse('${MubertConfig.baseUrl}${MubertConfig.publicPlaylists}');
      
      final response = await _client.get(
        url,
        headers: MubertConfig.getPublicHeaders(),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return PlaylistResponse.fromJson(data);
      } else {
        throw MubertException('Failed to load playlists: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error loading playlists: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // TRACK GENERATION
  // ═══════════════════════════════════════════════════════════════

  /// Generate track from channel
  Future<TrackModel> generateFromChannel({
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
      final request = ChannelTrackRequest(
        playlistIndex: playlistIndex,
        duration: duration,
        bpm: bpm,
        key: key,
        bitrate: bitrate ?? MubertConfig.defaultBitrate,
        format: format ?? MubertConfig.defaultFormat,
        intensity: intensity ?? MubertConfig.defaultIntensity,
        mode: mode ?? MubertConfig.defaultMode,
      );

      return await _generateTrack(request.toJson());
    } catch (e) {
      throw MubertException('Failed to generate track from channel: $e');
    }
  }

  /// Generate track from text prompt (Text-to-Music)
  Future<TrackModel> generateFromText({
    required String prompt,
    required int duration,
    int? bitrate,
    String? format,
    String? intensity,
    String? mode,
  }) async {
    try {
      if (prompt.length > 200) {
        throw MubertException('Prompt must be 200 characters or less');
      }

      final request = TextToMusicRequest(
        prompt: prompt,
        duration: duration,
        bitrate: bitrate ?? MubertConfig.defaultBitrate,
        format: format ?? MubertConfig.defaultFormat,
        intensity: intensity ?? MubertConfig.defaultIntensity,
        mode: mode ?? MubertConfig.defaultMode,
      );

      return await _generateTrack(request.toJson());
    } catch (e) {
      throw MubertException('Failed to generate track from text: $e');
    }
  }

  /// Generate track from image (Image-to-Music)
  Future<TrackModel> generateFromImage({
    required File imageFile,
    required int duration,
    int? bitrate,
    String? format,
    String? intensity,
    String? mode,
  }) async {
    try {
      final url = Uri.parse('${MubertConfig.baseUrl}${MubertConfig.publicTracks}');
      
      final request = http.MultipartRequest('POST', url);
      request.headers.addAll(MubertConfig.getPublicHeaders());
      
      // Add image
      request.files.add(
        await http.MultipartFile.fromPath('image', imageFile.path),
      );
      
      // Add parameters
      request.fields['duration'] = duration.toString();
      request.fields['bitrate'] = (bitrate ?? MubertConfig.defaultBitrate).toString();
      request.fields['format'] = format ?? MubertConfig.defaultFormat;
      request.fields['intensity'] = intensity ?? MubertConfig.defaultIntensity;
      request.fields['mode'] = mode ?? MubertConfig.defaultMode;

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TrackModel.fromJson(data['data']);
      } else {
        throw MubertException('Failed to generate from image: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error generating track from image: $e');
    }
  }

  /// Internal method to generate track
  Future<TrackModel> _generateTrack(Map<String, dynamic> requestBody) async {
    final url = Uri.parse('${MubertConfig.baseUrl}${MubertConfig.publicTracks}');
    
    final response = await _client.post(
      url,
      headers: MubertConfig.getPublicHeaders(),
      body: json.encode(requestBody),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(response.body);
      return TrackModel.fromJson(data['data']);
    } else {
      throw MubertException('Track generation failed: ${response.statusCode}');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // TRACK MANAGEMENT
  // ═══════════════════════════════════════════════════════════════

  /// Get track status (poll for completion)
  Future<TrackModel> getTrackStatus(String trackId) async {
    try {
      final url = Uri.parse('${MubertConfig.baseUrl}${MubertConfig.publicTracks}/$trackId');
      
      final response = await _client.get(
        url,
        headers: MubertConfig.getPublicHeaders(),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TrackModel.fromJson(data['data']);
      } else {
        throw MubertException('Failed to get track status: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error getting track status: $e');
    }
  }

  /// Get all tracks
  Future<TrackListResponse> getTracks({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicTracks}?limit=$limit&offset=$offset',
      );
      
      final response = await _client.get(
        url,
        headers: MubertConfig.getPublicHeaders(),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TrackListResponse.fromJson(data);
      } else {
        throw MubertException('Failed to load tracks: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error loading tracks: $e');
    }
  }

  /// Edit track
  Future<TrackModel> editTrack({
    required String trackId,
    int? duration,
    int? bitrate,
    String? format,
    String? intensity,
    List<String>? replaceInstruments,
    List<String>? replaceStems,
    List<String>? deleteInstruments,
    List<String>? deleteStems,
  }) async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicTracks}/$trackId/edit',
      );
      
      final request = TrackEditRequest(
        duration: duration,
        bitrate: bitrate,
        format: format,
        intensity: intensity,
        replaceInstruments: replaceInstruments,
        replaceStems: replaceStems,
        deleteInstruments: deleteInstruments,
        deleteStems: deleteStems,
      );

      final response = await _client.post(
        url,
        headers: MubertConfig.getPublicHeaders(),
        body: json.encode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TrackModel.fromJson(data['data']);
      } else {
        throw MubertException('Failed to edit track: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error editing track: $e');
    }
  }

  /// Generate similar track
  Future<TrackModel> generateSimilar({
    required String trackId,
    required int duration,
    int? bitrate,
    String? format,
    String? intensity,
    String? mode,
  }) async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicTracks}/$trackId/similar',
      );
      
      final requestBody = {
        'duration': duration,
        if (bitrate != null) 'bitrate': bitrate,
        if (format != null) 'format': format,
        if (intensity != null) 'intensity': intensity,
        if (mode != null) 'mode': mode,
      };

      final response = await _client.post(
        url,
        headers: MubertConfig.getPublicHeaders(),
        body: json.encode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TrackModel.fromJson(data['data']);
      } else {
        throw MubertException('Failed to generate similar track: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error generating similar track: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // STREAMING
  // ═══════════════════════════════════════════════════════════════

  /// Get streaming link
  Future<String> getStreamingLink({
    required String playlistIndex,
    int? bitrate,
    String? intensity,
    String? type,
  }) async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicStreaming}/get-link',
      );
      
      final request = StreamingLinkRequest(
        playlistIndex: playlistIndex,
        bitrate: bitrate,
        intensity: intensity,
        type: type,
      );

      final response = await _client.get(
        url,
        headers: MubertConfig.getPublicHeaders(),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final linkResponse = StreamingLinkResponse.fromJson(data);
        return linkResponse.data.link;
      } else {
        throw MubertException('Failed to get streaming link: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error getting streaming link: $e');
    }
  }

  /// Set streaming loop state
  Future<void> setLoopState({required bool loop, int? time}) async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicStreaming}/set-loop-state',
      );
      
      final request = SetLoopRequest(
        loop: loop ? 'on' : 'off',
        time: time,
      );

      final response = await _client.post(
        url,
        headers: MubertConfig.getPublicHeaders(),
        body: json.encode(request.toJson()),
      );

      if (response.statusCode != 204) {
        throw MubertException('Failed to set loop state: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error setting loop state: $e');
    }
  }

  /// Set streaming intensity
  Future<void> setIntensity(String intensity) async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicStreaming}/set-intensity',
      );
      
      final request = SetIntensityRequest(intensity: intensity);

      final response = await _client.post(
        url,
        headers: MubertConfig.getPublicHeaders(),
        body: json.encode(request.toJson()),
      );

      if (response.statusCode != 204) {
        throw MubertException('Failed to set intensity: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error setting intensity: $e');
    }
  }

  /// Restart stream
  Future<void> restartStream() async {
    try {
      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicStreaming}/restart',
      );

      final response = await _client.post(
        url,
        headers: MubertConfig.getPublicHeaders(),
      );

      if (response.statusCode != 204) {
        throw MubertException('Failed to restart stream: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error restarting stream: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // MUSIC LIBRARY
  // ═══════════════════════════════════════════════════════════════

  /// Get music library tracks with filters
  Future<TrackListResponse> getMusicLibraryTracks({
    int? bpm,
    String? genres,
    String? activities,
    String? themes,
    int? duration,
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final queryParams = <String, String>{
        'limit': limit.toString(),
        'offset': offset.toString(),
        if (bpm != null) 'bpm': bpm.toString(),
        if (genres != null) 'genres': genres,
        if (activities != null) 'activities': activities,
        if (themes != null) 'themes': themes,
        if (duration != null) 'duration': duration.toString(),
      };

      final url = Uri.parse(
        '${MubertConfig.baseUrl}${MubertConfig.publicMusicLibrary}/tracks',
      ).replace(queryParameters: queryParams);
      
      final response = await _client.get(
        url,
        headers: MubertConfig.getPublicHeaders(),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return TrackListResponse.fromJson(data);
      } else {
        throw MubertException('Failed to load library tracks: ${response.statusCode}');
      }
    } catch (e) {
      throw MubertException('Error loading library tracks: $e');
    }
  }

  /// Dispose resources
  void dispose() {
    _client.close();
  }
}

/// Mubert API Exception
class MubertException implements Exception {
  final String message;
  MubertException(this.message);

  @override
  String toString() => 'MubertException: $message';
}
