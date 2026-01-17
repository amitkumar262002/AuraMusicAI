/// 🎼 Track Generation Request Models
///
/// Models for creating track generation requests

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import '../config/mubert_config.dart';

part 'generation_request.g.dart';

/// Base Track Generation Request


@JsonSerializable(includeIfNull: false)
class TrackGenerationRequest extends Equatable {
  /// Duration in seconds
  final int duration;

  /// Audio bitrate (kbps)
  final int? bitrate;

  /// Audio format (mp3, wav)
  final String? format;

  /// Arrangement complexity (low, medium, high)
  final String? intensity;

  /// Composition type (track, loop, jingle, mix)
  final String? mode;

  const TrackGenerationRequest({
    required this.duration,
    this.bitrate,
    this.format,
    this.intensity,
    this.mode,
  });

  factory TrackGenerationRequest.fromJson(Map<String, dynamic> json) =>
      _$TrackGenerationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TrackGenerationRequestToJson(this);

  @override
  List<Object?> get props => [duration, bitrate, format, intensity, mode];
}

/// Channel-based Track Generation
@JsonSerializable(includeIfNull: false)
class ChannelTrackRequest extends TrackGenerationRequest {
  /// Playlist index (e.g., "1.0.0")
  @JsonKey(name: 'playlist_index')
  final String playlistIndex;

  /// Beats per minute
  final int? bpm;

  /// Music key (e.g., "C", "Am")
  final String? key;

  const ChannelTrackRequest({
    required this.playlistIndex,
    required super.duration,
    this.bpm,
    this.key,
    super.bitrate,
    super.format,
    super.intensity,
    super.mode,
  });

  factory ChannelTrackRequest.fromJson(Map<String, dynamic> json) =>
      _$ChannelTrackRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ChannelTrackRequestToJson(this);

  @override
  List<Object?> get props => [
        playlistIndex,
        duration,
        bpm,
        key,
        bitrate,
        format,
        intensity,
        mode,
      ];
}

/// Text-to-Music Request
@JsonSerializable(includeIfNull: false)
class TextToMusicRequest extends TrackGenerationRequest {
  /// Text prompt (max 200 characters)
  final String prompt;

  const TextToMusicRequest({
    required this.prompt,
    required super.duration,
    super.bitrate,
    super.format,
    super.intensity,
    super.mode,
  });

  factory TextToMusicRequest.fromJson(Map<String, dynamic> json) =>
      _$TextToMusicRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$TextToMusicRequestToJson(this);

  @override
  List<Object?> get props => [
        prompt,
        duration,
        bitrate,
        format,
        intensity,
        mode,
      ];
}

/// Track Edit Request
@JsonSerializable(includeIfNull: false)
class TrackEditRequest extends Equatable {
  /// New duration
  final int? duration;

  /// New bitrate
  final int? bitrate;

  /// New format
  final String? format;

  /// New intensity
  final String? intensity;

  /// Instruments to replace
  @JsonKey(name: 'replace_instruments')
  final List<String>? replaceInstruments;

  /// Stems to replace
  @JsonKey(name: 'replace_stems')
  final List<String>? replaceStems;

  /// Instruments to delete
  @JsonKey(name: 'delete_instruments')
  final List<String>? deleteInstruments;

  /// Stems to delete
  @JsonKey(name: 'delete_stems')
  final List<String>? deleteStems;

  const TrackEditRequest({
    this.duration,
    this.bitrate,
    this.format,
    this.intensity,
    this.replaceInstruments,
    this.replaceStems,
    this.deleteInstruments,
    this.deleteStems,
  });

  factory TrackEditRequest.fromJson(Map<String, dynamic> json) =>
      _$TrackEditRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TrackEditRequestToJson(this);

  @override
  List<Object?> get props => [
        duration,
        bitrate,
        format,
        intensity,
        replaceInstruments,
        replaceStems,
        deleteInstruments,
        deleteStems,
      ];
}

/// Streaming Link Request
@JsonSerializable(includeIfNull: false)
class StreamingLinkRequest extends Equatable {
  /// Playlist index to stream
  @JsonKey(name: 'playlist_index')
  final String playlistIndex;

  /// Audio bitrate
  final int? bitrate;

  /// Intensity
  final String? intensity;

  /// Streaming type (http, webrtc)
  final String? type;

  const StreamingLinkRequest({
    required this.playlistIndex,
    this.bitrate,
    this.intensity,
    this.type,
  });

  factory StreamingLinkRequest.fromJson(Map<String, dynamic> json) =>
      _$StreamingLinkRequestFromJson(json);

  Map<String, dynamic> toJson() => _$StreamingLinkRequestToJson(this);

  @override
  List<Object?> get props => [playlistIndex, bitrate, intensity, type];
}

/// Set Loop State Request
@JsonSerializable()
class SetLoopRequest extends Equatable {
  /// Loop state (on, off)
  final String loop;

  /// Current playback time
  final int? time;

  const SetLoopRequest({
    required this.loop,
    this.time,
  });

  factory SetLoopRequest.fromJson(Map<String, dynamic> json) =>
      _$SetLoopRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetLoopRequestToJson(this);

  @override
  List<Object?> get props => [loop, time];
}

/// Set Intensity Request
@JsonSerializable()
class SetIntensityRequest extends Equatable {
  /// New intensity level
  final String intensity;

  const SetIntensityRequest({required this.intensity});

  factory SetIntensityRequest.fromJson(Map<String, dynamic> json) =>
      _$SetIntensityRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetIntensityRequestToJson(this);

  @override
  List<Object?> get props => [intensity];
}

/// Streaming Link Response
@JsonSerializable()
class StreamingLinkResponse extends Equatable {
  final StreamingLinkData data;

  const StreamingLinkResponse({required this.data});

  factory StreamingLinkResponse.fromJson(Map<String, dynamic> json) =>
      _$StreamingLinkResponseFromJson(json);

  Map<String, dynamic> toJson() => _$StreamingLinkResponseToJson(this);

  @override
  List<Object?> get props => [data];
}

@JsonSerializable()
class StreamingLinkData extends Equatable {
  final String link;

  const StreamingLinkData({required this.link});

  factory StreamingLinkData.fromJson(Map<String, dynamic> json) =>
      _$StreamingLinkDataFromJson(json);

  Map<String, dynamic> toJson() => _$StreamingLinkDataToJson(this);

  @override
  List<Object?> get props => [link];
}

/// Generation Request Builder
class GenerationRequestBuilder {
  int? _duration;
  int? _bitrate;
  String? _format;
  String? _intensity;
  String? _mode;
  String? _playlistIndex;
  int? _bpm;
  String? _key;
  String? _prompt;

  GenerationRequestBuilder();

  GenerationRequestBuilder duration(int value) {
    _duration = value;
    return this;
  }

  GenerationRequestBuilder bitrate(int value) {
    _bitrate = value;
    return this;
  }

  GenerationRequestBuilder format(String value) {
    _format = value;
    return this;
  }

  GenerationRequestBuilder intensity(String value) {
    _intensity = value;
    return this;
  }

  GenerationRequestBuilder mode(String value) {
    _mode = value;
    return this;
  }

  GenerationRequestBuilder playlistIndex(String value) {
    _playlistIndex = value;
    return this;
  }

  GenerationRequestBuilder bpm(int value) {
    _bpm = value;
    return this;
  }

  GenerationRequestBuilder key(String value) {
    _key = value;
    return this;
  }

  GenerationRequestBuilder prompt(String value) {
    _prompt = value;
    return this;
  }

  /// Build channel-based request
  ChannelTrackRequest buildChannel() {
    assert(_duration != null, 'Duration is required');
    assert(_playlistIndex != null, 'Playlist index is required');

    return ChannelTrackRequest(
      playlistIndex: _playlistIndex!,
      duration: _duration!,
      bpm: _bpm,
      key: _key,
      bitrate: _bitrate,
      format: _format,
      intensity: _intensity,
      mode: _mode,
    );
  }

  /// Build text-to-music request
  TextToMusicRequest buildTextToMusic() {
    assert(_duration != null, 'Duration is required');
    assert(_prompt != null, 'Prompt is required');

    return TextToMusicRequest(
      prompt: _prompt!,
      duration: _duration!,
      bitrate: _bitrate,
      format: _format,
      intensity: _intensity,
      mode: _mode,
    );
  }

  /// Validate and apply defaults
  void _applyDefaults() {
    _bitrate ??= MubertConfig.defaultBitrate;
    _format ??= MubertConfig.defaultFormat;
    _intensity ??= MubertConfig.defaultIntensity;
    _mode ??= MubertConfig.defaultMode;
  }

  /// Reset builder
  void reset() {
    _duration = null;
    _bitrate = null;
    _format = null;
    _intensity = null;
    _mode = null;
    _playlistIndex = null;
    _bpm = null;
    _key = null;
    _prompt = null;
  }
}
