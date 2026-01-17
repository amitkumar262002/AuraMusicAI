import 'package:equatable/equatable.dart';

/// JioSaavn Song Model
class JioSaavnSong extends Equatable {
  final String id;
  final String name;
  final String album;
  final String year;
  final String releaseDate;
  final int duration;
  final String label;
  final String primaryArtists;
  final String singers;
  final String image;
  final List<DownloadUrl> downloadUrls;
  final String? language;
  final bool hasLyrics;
  final String? lyricsSnippet;
  final String? copyright;
  final int playCount;
  final String? explicitContent;

  const JioSaavnSong({
    required this.id,
    required this.name,
    required this.album,
    required this.year,
    required this.releaseDate,
    required this.duration,
    required this.label,
    required this.primaryArtists,
    required this.singers,
    required this.image,
    required this.downloadUrls,
    this.language,
    required this.hasLyrics,
    this.lyricsSnippet,
    this.copyright,
    required this.playCount,
    this.explicitContent,
  });

  factory JioSaavnSong.fromJson(Map<String, dynamic> json) {
    return JioSaavnSong(
      id: json['id'] ?? '',
      name: json['name'] ?? json['song'] ?? 'Unknown',
      album: json['album'] ?? 'Unknown Album',
      year: json['year']?.toString() ?? '',
      releaseDate: json['releaseDate'] ?? json['release_date'] ?? '',
      duration: int.tryParse(json['duration']?.toString() ?? '0') ?? 0,
      label: json['label'] ?? '',
      primaryArtists: json['primaryArtists'] ?? json['primary_artists'] ?? 'Unknown Artist',
      singers: json['singers'] ?? json['primaryArtists'] ?? '',
      image: json['image'] ?? '',
      downloadUrls: (json['downloadUrl'] as List?)
              ?.map((e) => DownloadUrl.fromJson(e))
              .toList() ??
          [],
      language: json['language'],
      hasLyrics: json['hasLyrics'] ?? json['has_lyrics'] ?? false,
      lyricsSnippet: json['lyricsSnippet'] ?? json['lyrics_snippet'],
      copyright: json['copyright'],
      playCount: int.tryParse(json['playCount']?.toString() ?? '0') ?? 0,
      explicitContent: json['explicitContent']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'album': album,
      'year': year,
      'releaseDate': releaseDate,
      'duration': duration,
      'label': label,
      'primaryArtists': primaryArtists,
      'singers': singers,
      'image': image,
      'downloadUrl': downloadUrls.map((e) => e.toJson()).toList(),
      'language': language,
      'hasLyrics': hasLyrics,
      'lyricsSnippet': lyricsSnippet,
      'copyright': copyright,
      'playCount': playCount,
      'explicitContent': explicitContent,
    };
  }

  /// Get highest quality download URL
  String? get bestQualityUrl {
    if (downloadUrls.isEmpty) return null;
    // Return 320kbps if available, else highest quality
    final best = downloadUrls.firstWhere(
      (url) => url.quality == '320kbps',
      orElse: () => downloadUrls.last,
    );
    return best.link;
  }

  /// Format duration as MM:SS
  String get formattedDuration {
    final minutes = (duration / 60).floor();
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  List<Object?> get props => [
        id,
        name,
        album,
        year,
        duration,
        primaryArtists,
        image,
      ];
}

/// Download URL with quality
class DownloadUrl extends Equatable {
  final String quality;
  final String link;

  const DownloadUrl({
    required this.quality,
    required this.link,
  });

  factory DownloadUrl.fromJson(Map<String, dynamic> json) {
    return DownloadUrl(
      quality: json['quality'] ?? '',
      link: json['link'] ?? json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quality': quality,
      'link': link,
    };
  }

  @override
  List<Object?> get props => [quality, link];
}

/// Search Results
class JioSaavnSearchResult extends Equatable {
  final List<JioSaavnSong> songs;
  final int total;
  final int start;

  const JioSaavnSearchResult({
    required this.songs,
    required this.total,
    required this.start,
  });

  factory JioSaavnSearchResult.fromJson(Map<String, dynamic> json) {
    return JioSaavnSearchResult(
      songs: (json['results'] as List?)
              ?.map((e) => JioSaavnSong.fromJson(e))
              .toList() ??
          (json['data']?['results'] as List?)
              ?.map((e) => JioSaavnSong.fromJson(e))
              .toList() ??
          [],
      total: json['total'] ?? json['data']?['total'] ?? 0,
      start: json['start'] ?? json['data']?['start'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [songs, total, start];
}

/// Album Model
class JioSaavnAlbum extends Equatable {
  final String id;
  final String name;
  final String year;
  final String primaryArtists;
  final String image;
  final int songCount;
  final List<JioSaavnSong> songs;

  const JioSaavnAlbum({
    required this.id,
    required this.name,
    required this.year,
    required this.primaryArtists,
    required this.image,
    required this.songCount,
    required this.songs,
  });

  factory JioSaavnAlbum.fromJson(Map<String, dynamic> json) {
    return JioSaavnAlbum(
      id: json['id'] ?? '',
      name: json['name'] ?? json['title'] ?? 'Unknown Album',
      year: json['year']?.toString() ?? '',
      primaryArtists: json['primaryArtists'] ?? json['primary_artists'] ?? '',
      image: json['image'] ?? '',
      songCount: int.tryParse(json['songCount']?.toString() ?? '0') ?? 0,
      songs: (json['songs'] as List?)
              ?.map((e) => JioSaavnSong.fromJson(e))
              .toList() ??
          [],
    );
  }

  @override
  List<Object?> get props => [id, name, year, songCount];
}

/// Playlist Model
class JioSaavnPlaylist extends Equatable {
  final String id;
  final String name;
  final String image;
  final int songCount;
  final List<JioSaavnSong> songs;

  const JioSaavnPlaylist({
    required this.id,
    required this.name,
    required this.image,
    required this.songCount,
    required this.songs,
  });

  factory JioSaavnPlaylist.fromJson(Map<String, dynamic> json) {
    return JioSaavnPlaylist(
      id: json['id'] ?? '',
      name: json['name'] ?? json['title'] ?? 'Unknown Playlist',
      image: json['image'] ?? '',
      songCount: int.tryParse(json['songCount']?.toString() ?? '0') ?? 0,
      songs: (json['songs'] as List?)
              ?.map((e) => JioSaavnSong.fromJson(e))
              .toList() ??
          [],
    );
  }

  @override
  List<Object?> get props => [id, name, songCount];
}
