/// 🔐 Mubert API Configuration
/// 
/// This file contains all API credentials and base URLs for Mubert AI Music API v3.
/// API Format: 1A
/// 
/// ⚠️ SECURITY: Never commit real credentials to version control!
/// Use environment variables or secure storage in production.

class MubertConfig {
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                      API BASE URLS                              ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  static const String baseUrl = 'https://music-api.mubert.com/api/v3';
  static const String streamUrl = 'https://stream.mubert.com/b2b/v3';
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                 COMPANY CREDENTIALS (Service)                   ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Company ID - Used for service-level API calls
  /// To get credentials, contact: business@mubert.com
  static const String companyId = 'YOUR_COMPANY_ID';
  
  /// License Token - Used with Company ID for authentication
  static const String licenseToken = 'YOUR_LICENSE_TOKEN';
  
  /// License ID - Your specific license identifier
  static const String licenseId = 'YOUR_LICENSE_ID';
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║               CUSTOMER CREDENTIALS (Public)                     ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Customer ID - App user identifier
  /// Each end-user should have their own customer credentials
  static String customerId = 'YOUR_CUSTOMER_ID';
  
  /// Access Token - Customer authentication token
  static String accessToken = 'YOUR_ACCESS_TOKEN';
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                    API ENDPOINTS                                ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Service Endpoints
  static const String serviceLicenses = '/service/licenses';
  static const String serviceCustomers = '/service/customers';
  
  /// Public Endpoints
  static const String publicPlaylists = '/public/playlists';
  static const String publicTracks = '/public/tracks';
  static const String publicStreaming = '/public/streaming';
  static const String publicMusicLibrary = '/public/music-library';
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                  API CONFIGURATION                              ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Default request timeout
  static const Duration requestTimeout = Duration(seconds: 30);
  
  /// Track generation polling interval
  static const Duration pollingInterval = Duration(seconds: 3);
  
  /// Maximum track duration (seconds)
  static const int maxTrackDuration = 1500; // 25 minutes
  
  /// Minimum track duration (seconds)
  static const int minTrackDuration = 15;
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                  SUPPORTED PARAMETERS                           ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Available bitrates (kbps)
  static const List<int> supportedBitrates = [32, 96, 128, 192, 256, 320];
  
  /// Default bitrate
  static const int defaultBitrate = 128;
  
  /// Available formats
  static const List<String> supportedFormats = ['mp3', 'wav'];
  
  /// Default format
  static const String defaultFormat = 'mp3';
  
  /// Available intensities
  static const List<String> supportedIntensities = ['low', 'medium', 'high'];
  
  /// Default intensity
  static const String defaultIntensity = 'high';
  
  /// Available modes
  static const List<String> supportedModes = ['track', 'loop', 'jingle', 'mix'];
  
  /// Default mode
  static const String defaultMode = 'track';
  
  /// Available streaming types
  static const List<String> supportedStreamTypes = ['http', 'webrtc'];
  
  /// Default stream type
  static const String defaultStreamType = 'http';
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                  TRACK EDITING OPTIONS                          ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Available instruments
  static const List<String> instruments = [
    'DRUMS',
    'PERCS',
    'HATS',
    'CLAPS',
    'BASS',
    'MIDS',
    'LEADS',
    'FX',
    'VOCALS',
    'PADS',
    'RISER',
    'IMPACT',
  ];
  
  /// Available stems
  static const List<String> stems = [
    'DRUMS', // includes: DRUMS, PERCS, HATS, CLAPS
    'BASS',  // includes: BASS
    'LEADS', // includes: MIDS, LEADS, PADS
    'VOCALS', // includes: VOCALS
    'FX',    // includes: FX, RISER, IMPACT
  ];
  
  /// Stem compositions
  static const Map<String, List<String>> stemInstruments = {
    'DRUMS': ['DRUMS', 'PERCS', 'HATS', 'CLAPS'],
    'BASS': ['BASS'],
    'LEADS': ['MIDS', 'LEADS', 'PADS'],
    'VOCALS': ['VOCALS'],
    'FX': ['FX', 'RISER', 'IMPACT'],
  };
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                  MUSIC KEYS                                     ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// All available music keys
  static const List<String> musicKeys = [
    'C',
    'Cm',
    'C#',
    'C#m',
    'D',
    'Dm',
    'D#',
    'D#m',
    'E',
    'Em',
    'F',
    'Fm',
    'F#',
    'F#m',
    'G',
    'Gm',
    'G#',
    'G#m',
    'A',
    'Am',
    'A#',
    'A#m',
    'B',
    'Bm',
  ];
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                  HELPER METHODS                                 ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Get service headers
  static Map<String, String> getServiceHeaders() {
    return {
      'Content-Type': 'application/json',
      'company-id': companyId,
      'license-token': licenseToken,
    };
  }
  
  /// Get public headers
  static Map<String, String> getPublicHeaders() {
    return {
      'Content-Type': 'application/json',
      'customer-id': customerId,
      'access-token': accessToken,
    };
  }
  
  /// Validate bitrate
  static bool isValidBitrate(int bitrate) {
    return supportedBitrates.contains(bitrate);
  }
  
  /// Validate format
  static bool isValidFormat(String format) {
    return supportedFormats.contains(format.toLowerCase());
  }
  
  /// Validate intensity
  static bool isValidIntensity(String intensity) {
    return supportedIntensities.contains(intensity.toLowerCase());
  }
  
  /// Validate mode
  static bool isValidMode(String mode) {
    return supportedModes.contains(mode.toLowerCase());
  }
  
  /// Validate duration
  static bool isValidDuration(int duration) {
    return duration >= minTrackDuration && duration <= maxTrackDuration;
  }
  
  /// Validate music key
  static bool isValidKey(String key) {
    return musicKeys.contains(key);
  }
  
  /// Get full URL
  static String getFullUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }
  
  // ╔════════════════════════════════════════════════════════════════╗
  // ║                  ENVIRONMENT SETUP                              ║
  // ╚════════════════════════════════════════════════════════════════╝
  
  /// Initialize with credentials (for production)
  static void initialize({
    required String compId,
    required String licToken,
    required String licId,
    String? custId,
    String? accToken,
  }) {
    // In production, these would be set from secure storage
    // For now, this is a placeholder
    // TODO: Implement secure credential storage
  }
  
  /// Check if credentials are configured
  static bool get isConfigured {
    return companyId != 'YOUR_COMPANY_ID' &&
        licenseToken != 'YOUR_LICENSE_TOKEN' &&
        customerId != 'YOUR_CUSTOMER_ID' &&
        accessToken != 'YOUR_ACCESS_TOKEN';
  }
  
  /// Get configuration status
  static String get configStatus {
    if (!isConfigured) {
      return '''
⚠️ API NOT CONFIGURED ⚠️

Please update lib/config/mubert_config.dart with your Mubert API credentials:

1. Contact Mubert team: business@mubert.com
2. Request API v3 access
3. Update the following in mubert_config.dart:
   - companyId
   - licenseToken
   - licenseId
   - customerId
   - accessToken

For more information, see MUBERT_API.md
''';
    }
    return '✅ API Configured';
  }
}

/// Mode type enum
enum TrackMode {
  track,
  loop,
  jingle,
  mix;

  String get value => name;
}

/// Intensity type enum
enum TrackIntensity {
  low,
  medium,
  high;

  String get value => name;
}

/// Format type enum
enum TrackFormat {
  mp3,
  wav;

  String get value => name;
}

/// Stream type enum
enum StreamType {
  http,
  webrtc;

  String get value => name;
}
