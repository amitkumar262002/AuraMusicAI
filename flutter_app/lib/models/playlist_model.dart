/// 🎼 Playlist & Channel Models
/// 
/// Represents music channels, categories, and groups from Mubert

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_model.g.dart';

/// Playlist Channel Model
@JsonSerializable()
class PlaylistChannelModel extends Equatable {
  /// Unique playlist index (e.g., "1.0.0")
  @JsonKey(name: 'playlist_index')
  final String playlistIndex;

  /// Category name (e.g., "Calm", "Energetic")
  final String category;

  /// Group name (e.g., "Ambient", "Electronic")
  final String group;

  /// Channel name (e.g., "Meditation", "Workout")
  final String channel;

  /// Generation parameters for this channel
  final List<ChannelParams> params;

  const PlaylistChannelModel({
    required this.playlistIndex,
    required this.category,
    required this.group,
    required this.channel,
    required this.params,
  });

  factory PlaylistChannelModel.fromJson(Map<String, dynamic> json) =>
      _$PlaylistChannelModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistChannelModelToJson(this);

  /// Get category ID
  int get categoryId {
    final parts = playlistIndex.split('.');
    return parts.isNotEmpty ? int.tryParse(parts[0]) ?? 0 : 0;
  }

  /// Get group ID
  int get groupId {
    final parts = playlistIndex.split('.');
    return parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
  }

  /// Get channel ID
  int get channelId {
    final parts = playlistIndex.split('.');
    return parts.length > 2 ? int.tryParse(parts[2]) ?? 0 : 0;
  }

  /// Get BPM range if available
  BpmRange? get bpmRange {
    if (params.isEmpty) return null;
    final bpm = params.first.bpm;
    if (bpm == null) return null;
    return BpmRange(
      min: bpm.gt ?? 0,
      max: bpm.lt ?? 200,
    );
  }

  /// Get available keys
  List<String> get availableKeys {
    if (params.isEmpty) return [];
    return params.first.keys ?? [];
  }

  /// Get display name
  String get displayName => channel;

  /// Get full path
  String get fullPath => '$category / $group / $channel';

  @override
  List<Object?> get props => [
        playlistIndex,
        category,
        group,
        channel,
        params,
      ];
}

/// Channel Parameters
@JsonSerializable()
class ChannelParams extends Equatable {
  /// BPM range
  final BpmParam? bpm;

  /// Available keys
  final List<String>? keys;

  const ChannelParams({
    this.bpm,
    this.keys,
  });

  factory ChannelParams.fromJson(Map<String, dynamic> json) =>
      _$ChannelParamsFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelParamsToJson(this);

  @override
  List<Object?> get props => [bpm, keys];
}

/// BPM Parameter (range)
@JsonSerializable()
class BpmParam extends Equatable {
  /// Greater than (minimum BPM)
  final int? gt;

  /// Less than (maximum BPM)
  final int? lt;

  const BpmParam({
    this.gt,
    this.lt,
  });

  factory BpmParam.fromJson(Map<String, dynamic> json) =>
      _$BpmParamFromJson(json);

  Map<String, dynamic> toJson() => _$BpmParamToJson(this);

  @override
  List<Object?> get props => [gt, lt];
}

/// BPM Range helper
class BpmRange {
  final int min;
  final int max;

  const BpmRange({
    required this.min,
    required this.max,
  });

  bool contains(int bpm) => bpm >= min && bpm <= max;

  @override
  String toString() => '$min-$max BPM';
}

/// Playlist Response
@JsonSerializable()
class PlaylistResponse extends Equatable {
  final List<PlaylistChannelModel> data;

  const PlaylistResponse({required this.data});

  factory PlaylistResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaylistResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistResponseToJson(this);

  /// Group playlists by category
  Map<String, List<PlaylistChannelModel>> get byCategory {
    final Map<String, List<PlaylistChannelModel>> grouped = {};
    for (final playlist in data) {
      grouped.putIfAbsent(playlist.category, () => []).add(playlist);
    }
    return grouped;
  }

  /// Group playlists by group
  Map<String, List<PlaylistChannelModel>> get byGroup {
    final Map<String, List<PlaylistChannelModel>> grouped = {};
    for (final playlist in data) {
      grouped.putIfAbsent(playlist.group, () => []).add(playlist);
    }
    return grouped;
  }

  /// Get all unique categories
  List<String> get categories {
    return data.map((p) => p.category).toSet().toList()..sort();
  }

  /// Get all unique groups
  List<String> get groups {
    return data.map((p) => p.group).toSet().toList()..sort();
  }

  /// Find playlist by index
  PlaylistChannelModel? findByIndex(String index) {
    try {
      return data.firstWhere((p) => p.playlistIndex == index);
    } catch (e) {
      return null;
    }
  }

  @override
  List<Object?> get props => [data];
}

/// User Playlist (local)
@JsonSerializable()
class UserPlaylist extends Equatable {
  /// Unique ID
  final String id;

  /// Playlist name
  final String name;

  /// Description
  final String? description;

  /// Cover image URL
  final String? coverUrl;

  /// Track IDs in this playlist
  final List<String> trackIds;

  /// Creation timestamp
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  /// Last updated timestamp
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Is favorite
  @JsonKey(name: 'is_favorite')
  final bool isFavorite;

  const UserPlaylist({
    required this.id,
    required this.name,
    this.description,
    this.coverUrl,
    required this.trackIds,
    required this.createdAt,
    required this.updatedAt,
    this.isFavorite = false,
  });

  factory UserPlaylist.fromJson(Map<String, dynamic> json) =>
      _$UserPlaylistFromJson(json);

  Map<String, dynamic> toJson() => _$UserPlaylistToJson(this);

  /// Get track count
  int get trackCount => trackIds.length;

  /// Check if empty
  bool get isEmpty => trackIds.isEmpty;

  /// Copy with
  UserPlaylist copyWith({
    String? id,
    String? name,
    String? description,
    String? coverUrl,
    List<String>? trackIds,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFavorite,
  }) {
    return UserPlaylist(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      trackIds: trackIds ?? this.trackIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        coverUrl,
        trackIds,
        createdAt,
        updatedAt,
        isFavorite,
      ];
}
