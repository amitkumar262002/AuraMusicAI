# 🎵 AuraMusixAI

<div align="center">

![AuraMusixAI Banner](./assets/banner.png)

### AI-Powered Music Generation & Streaming Platform

**Create. Stream. Experience. AI Music Like Never Before.**

[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.38.5-02569B?logo=flutter)](https://flutter.dev)
[![Powered by Mubert](https://img.shields.io/badge/Powered%20by-Mubert%20AI-purple)](https://mubert.com)

</div>

---

## 🌟 Features

### 🎨 AI Music Generation
- **Text-to-Music**: Transform your words into unique soundscapes
- **Image-to-Music**: Upload images and generate matching music moods
- **Prompt-based Generation**: Describe your desired vibe and let AI compose
- **Real-time Streaming**: Infinite AI-generated music streams
- **Custom Parameters**: Control BPM, intensity, duration, and music keys

### 🎧 Advanced Playback
- **High-Quality Audio**: Support for multiple bitrates (32-320 kbps)
- **Multiple Formats**: MP3 and WAV export options
- **Loop Modes**: Track, Jingle, Loop, and Mix compositions
- **Intensity Control**: Low, Medium, High arrangement complexity
- **Seamless Transitions**: Smooth crossfading between tracks

### 📚 Music Library
- **Smart Categories**: Browse by mood, genre, activity, theme
- **10,000+ AI Tracks**: Pre-generated library from Mubert
- **Custom Playlists**: Create and manage your collections
- **Offline Mode**: Download and listen without internet
- **History & Favorites**: Track your listening journey

### 🎛️ Professional Controls
- **Track Editing**: Replace or delete instruments and stems
  - Drums, Bass, Leads, Vocals, FX
  - Individual instrument control (Hats, Claps, Pads, etc.)
- **Similar Track Generation**: Create variations of existing tracks
- **BPM/Key Matching**: Generate music in specific keys and tempos
- **Duration Control**: From 15s jingles to 25-minute compositions

### ✨ Premium UI/UX
- **Glassmorphism Design**: Modern frosted glass aesthetics
- **Dark Mode Optimized**: Easy on the eyes, stunning visuals
- **Smooth Animations**: Micro-interactions for every action
- **Material 3**: Latest Material Design guidelines
- **Dynamic Colors**: Adaptive color schemes (Android 12+)
- **Responsive Layout**: Perfect on all screen sizes

---

## 🏗️ Architecture

### 📁 Project Structure
```
lib/
├── API/
│   ├── mubert_api.dart          # Mubert API client
│   ├── music_library_api.dart   # Library endpoints
│   └── streaming_api.dart       # Streaming endpoints
├── models/
│   ├── track_model.dart         # Track data model
│   ├── generation_model.dart    # Generation parameters
│   ├── playlist_model.dart      # Playlist structure
│   └── customer_model.dart      # User/customer data
├── services/
│   ├── audio_service.dart       # Audio playback handler
│   ├── mubert_service.dart      # Mubert integration
│   ├── cache_service.dart       # Local caching
│   ├── download_service.dart    # Track downloads
│   └── auth_service.dart        # API authentication
├── screens/
│   ├── home_screen.dart         # Main dashboard
│   ├── generate_screen.dart     # AI generation UI
│   ├── library_screen.dart      # Music library
│   ├── streaming_screen.dart    # Live streaming
│   ├── player_screen.dart       # Now playing
│   └── settings_screen.dart     # App settings
├── widgets/
│   ├── track_card.dart          # Track display widget
│   ├── generation_form.dart     # Generation controls
│   ├── audio_visualizer.dart    # Waveform display
│   └── glass_container.dart     # Glassmorphism widget
└── main.dart                    # App entry point
```

### 🔧 Technology Stack
- **Framework**: Flutter 3.38.5+ / Dart 3.9.10+
- **State Management**: Provider + ValueNotifier
- **Audio**: just_audio + audio_service
- **Storage**: Hive (local database)
- **HTTP**: http package
- **UI**: Material 3, dynamic_color
- **API**: Mubert AI Music API v3

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.38.5 or higher
- Dart SDK 3.9.10 or higher
- Android Studio / VS Code
- Mubert API credentials

### 📝 API Setup

1. **Get Mubert API Keys**
   - Contact Mubert team at `business@mubert.com`
   - Request API v3 access
   - Obtain your credentials:
     - `COMPANY_ID` and `LICENSE_TOKEN` (for service endpoints)
     - `CUSTOMER_ID` and `ACCESS_TOKEN` (for public endpoints)

2. **Configure API Keys**
   
   Create `lib/config/api_config.dart`:
   ```dart
   class MubertConfig {
     static const String baseUrl = 'https://music-api.mubert.com/api/v3';
     static const String streamUrl = 'https://stream.mubert.com/b2b/v3';
     
     // Service credentials (Company level)
     static const String companyId = 'YOUR_COMPANY_ID';
     static const String licenseToken = 'YOUR_LICENSE_TOKEN';
     
     // Customer credentials (App users)
     static String customerId = 'YOUR_CUSTOMER_ID';
     static String accessToken = 'YOUR_ACCESS_TOKEN';
   }
   ```

### 📦 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/AuraMusixAI.git
   cd AuraMusixAI
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

---

## 🎯 Core Features Implementation

### 🎵 Generate AI Music

#### Text-to-Music
```dart
final track = await MubertService.generateFromText(
  prompt: 'Upbeat electronic dance music with heavy bass',
  duration: 120,
  intensity: 'high',
  format: 'mp3',
  bitrate: 320,
);
```

#### Image-to-Music
```dart
final track = await MubertService.generateFromImage(
  imagePath: '/path/to/image.jpg',
  duration: 180,
  mode: 'track',
);
```

#### Channel-based Generation
```dart
final track = await MubertService.generateFromChannel(
  playlistIndex: '1.0.0',  // Category.Group.Channel
  duration: 60,
  bpm: 120,
  key: 'C#',
  mode: 'loop',
);
```

### 🎶 Music Streaming
```dart
final streamLink = await MubertService.getStreamingLink(
  playlistIndex: '3.0.0',
  bitrate: 320,
  intensity: 'medium',
);

// Control streaming
await MubertService.setLoopState(loop: true);
await MubertService.setIntensity('high');
await MubertService.restartStream();
```

### 📚 Browse Music Library
```dart
// Get library parameters
final params = await MubertService.getLibraryParams();

// Filter tracks
final tracks = await MubertService.getLibraryTracks(
  bpm: 120,
  genres: ['Nu Disco'],
  duration: 180,
);
```

### ✏️ Edit Tracks
```dart
// Replace instruments
await MubertService.editTrack(
  trackId: 'TRACK_ID',
  replaceInstruments: ['HATS', 'PADS'],
);

// Delete stems
await MubertService.editTrack(
  trackId: 'TRACK_ID',
  deleteStems: ['BASS', 'FX'],
);
```

---

## 🎨 Design Philosophy

### Glassmorphism & Modern UI
- **Frosted Glass Effects**: Backdrop blur with transparency
- **Vibrant Gradients**: Purple, pink, blue color schemes
- **Smooth Animations**: 60fps transitions
- **Micro-interactions**: Hover, tap, swipe feedback
- **Accessibility**: High contrast, readable fonts

### Color Palette
```
Primary: #8B5CF6 (Purple 500)
Secondary: #EC4899 (Pink 500)
Accent: #3B82F6 (Blue 500)
Background: #0F1419 (Dark Gray)
Surface: #1E293B (Slate 800)
```

---

## 📖 API Documentation

### Mubert API v3 Endpoints

#### Authentication
All requests require headers:
```
company-id: COMPANY_ID
license-token: LICENSE_TOKEN
```
or
```
customer-id: CUSTOMER_ID
access-token: ACCESS_TOKEN
```

#### Key Endpoints
- `POST /public/tracks` - Generate new track
- `GET /public/tracks` - List all tracks
- `GET /public/streaming/get-link` - Get streaming URL
- `GET /public/playlists` - List channels
- `GET /public/music-library/tracks` - Browse library
- `POST /public/tracks/{id}/edit` - Edit existing track

---

## 🔐 License & Legal

### License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

### Mubert API Terms
- Mubert API requires commercial licensing
- Generated tracks belong to the license holder
- Follow [Mubert's Terms of Service](https://mubert.com/terms)

### Disclaimer
```
AuraMusixAI is a third-party application utilizing Mubert AI Music API.
All generated music content is created by Mubert's AI technology.
Users must comply with Mubert's licensing terms and usage policies.
This app is not affiliated with or endorsed by Mubert.
```

---

## 🤝 Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

### Development Workflow
1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📱 Screenshots

| Home Screen | Generation Studio | Music Library | Now Playing |
|------------|------------------|---------------|-------------|
| ![Home](./screenshots/home.png) | ![Generate](./screenshots/generate.png) | ![Library](./screenshots/library.png) | ![Player](./screenshots/player.png) |

---

## 🗺️ Roadmap

### Version 1.0 (Current)
- ✅ Mubert API integration
- ✅ Text-to-music generation
- ✅ Image-to-music support
- ✅ Music streaming
- ✅ Library browsing
- ✅ Offline playback

### Version 2.0 (Planned)
- 🔄 Social sharing features
- 🔄 Collaborative playlists
- 🔄 AI mood detection
- 🔄 Voice commands
- 🔄 Cross-platform sync

### Future Ideas
- 💡 AR music visualizations
- 💡 Live DJ mixing mode
- 💡 Music NFT minting
- 💡 Community marketplace

---

## 💬 Support

- **Issues**: [GitHub Issues](https://github.com/yourusername/AuraMusixAI/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/AuraMusixAI/discussions)
- **Email**: support@auramusixai.com

---

## 👏 Acknowledgments

- **Mubert API**: For providing incredible AI music technology
- **Flutter Team**: For the amazing framework
- **Musify**: Original inspiration for app architecture
- **Community**: All contributors and testers

---

<div align="center">

### Made with ❤️ and AI

**[Website](https://auramusixai.com)** • **[Documentation](https://docs.auramusixai.com)** • **[Discord](https://discord.gg/auramusixai)**

</div>
#   A u r a M u s i c A I  
 