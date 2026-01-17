/// JioSaavn API Configuration
class JioSaavnConfig {
  // Base URLs
  static const String baseUrl = 'https://jiosaavn-api-privatecvc.vercel.app';
  
  // API Endpoints
  static const String search = '/search';
  static const String searchSongs = '/search/songs';
  static const String searchAlbums = '/search/albums';
  static const String searchPlaylists = '/search/playlists';
  static const String song = '/song';
  static const String album = '/album';
  static const String playlist = '/playlist';
  static const String lyrics = '/lyrics';
  
  // Headers
  static Map<String, String> getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  // Quality options
  static const List<String> audioQualities = ['12kbps', '48kbps', '96kbps', '160kbps', '320kbps'];
  static const String defaultQuality = '320kbps';
  
  // Search limits
  static const int defaultLimit = 20;
  static const int maxLimit = 50;
}
