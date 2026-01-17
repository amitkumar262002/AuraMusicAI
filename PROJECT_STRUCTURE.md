# 🏗️ AuraMusixAI - Project Architecture

## 📁 Complete Project Structure

```
AuraMusixAI/
├── README.md                          # Main project documentation
├── MUBERT_API.md                      # Complete Mubert API guide
├── SETUP.md                           # Setup instructions  
├── LICENSE                            # MIT License
├── .gitignore                         # Git ignore rules
│
├── flutter_app/                       # Main Flutter application
│   ├── pubspec.yaml                   # Flutter dependencies
│   ├── analysis_options.yaml          # Linter rules
│   ├── android/                       # Android configuration
│   ├── ios/                           # iOS configuration
│   ├── web/                           # Web configuration
│   ├── windows/                       # Windows configuration
│   ├── macos/                         # macOS configuration
│   ├── linux/                         # Linux configuration
│   │
│   ├── assets/                        # Application assets
│   │   ├── images/                    # Image assets
│   │   │   ├── logo.png              # App logo
│   │   │   ├── logo_circle.png       # Circular logo
│   │   │   ├── banner.png            # App banner
│   │   │   ├── placeholder_album.png
│   │   │   └── background/           # Background images
│   │   ├── icons/                     # Icon assets
│   │   ├── animations/                # Lottie animations
│   │   │   ├── loading.json
│   │   │   ├── music_wave.json
│   │   │   └── generating.json
│   │   └── fonts/                     # Custom fonts
│   │       ├── Poppins-Regular.ttf
│   │       ├── Poppins-Medium.ttf
│   │       ├── Poppins-SemiBold.ttf
│   │       ├── Poppins-Bold.ttf
│   │       ├── Inter-Regular.ttf
│   │       ├── Inter-Medium.ttf
│   │       └── Inter-Bold.ttf
│   │
│   └── lib/                           # Main source code
│       ├── main.dart                  # App entry point
│       │
│       ├── config/                    # Configuration files
│       │   ├── mubert_config.dart     # Mubert API config
│       │   ├── app_config.dart        # App configuration
│       │   ├── theme_config.dart      # Theme settings
│       │   └── router_config.dart     # Navigation routes
│       │
│       ├── core/                      # Core utilities
│       │   ├── constants/             # App constants
│       │   │   ├── app_constants.dart
│       │   │   ├── api_constants.dart
│       │   │   └── ui_constants.dart
│       │   ├── errors/                # Error handling
│       │   │   ├── failures.dart
│       │   │   └── exceptions.dart
│       │   ├── network/               # Network utilities
│       │   │   ├── network_info.dart
│       │   │   └── dio_client.dart
│       │   └── utils/                 # Utility functions
│       │       ├── logger.dart
│       │       ├── validators.dart
│       │       └── formatters.dart
│       │
│       ├── data/                      # Data layer
│       │   ├── datasources/           # Data sources
│       │   │   ├── mubert_api_datasource.dart
│       │   │   ├── local_datasource.dart
│       │   │   └── cache_datasource.dart
│       │   ├── models/                # Data models (see Models section)
│       │   └── repositories/          # Repository implementations
│       │       ├── track_repository_impl.dart
│       │       ├── playlist_repository_impl.dart
│       │       └── streaming_repository_impl.dart
│       │
│       ├── domain/                    # Business logic layer
│       │   ├── entities/              # Business entities
│       │   │   ├── track.dart
│       │   │   ├── playlist.dart
│       │   │   └── generation_params.dart
│       │   ├── repositories/          # Repository interfaces
│       │   │   ├── track_repository.dart
│       │   │   ├── playlist_repository.dart
│       │   │   └── streaming_repository.dart
│       │   └── usecases/              # Use cases
│       │       ├── generate_track_usecase.dart
│       │       ├── get_playlists_usecase.dart
│       │       ├── stream_music_usecase.dart
│       │       ├── edit_track_usecase.dart
│       │       └── browse_library_usecase.dart
│       │
│       ├── models/                    # Data models
│       │   ├── track_model.dart       # ✅ Created
│       │   ├── playlist_model.dart    # ✅ Created
│       │   ├── generation_request.dart # ✅ Created
│       │   ├── library_params.dart
│       │   ├── customer_model.dart
│       │   └── license_model.dart
│       │
│       ├── services/                  # Services layer
│       │   ├── mubert_service.dart    # Main Mubert API service
│       │   ├── audio_service.dart     # Audio playback
│       │   ├── cache_service.dart     # Local caching
│       │   ├── download_service.dart  # Track downloads
│       │   ├── auth_service.dart      # Authentication
│       │   └── notification_service.dart
│       │
│       ├── providers/                 # State management
│       │   ├── track_provider.dart
│       │   ├── playlist_provider.dart
│       │   ├── player_provider.dart
│       │   ├── library_provider.dart
│       │   ├── generation_provider.dart
│       │   └── theme_provider.dart
│       │
│       ├── presentation/              # UI layer
│       │   ├── screens/               # App screens
│       │   │   ├── home/
│       │   │   │   ├── home_screen.dart
│       │   │   │   └── widgets/
│       │   │   ├── generate/
│       │   │   │   ├── generate_screen.dart
│       │   │   │   ├── text_to_music_screen.dart
│       │   │   │   ├── image_to_music_screen.dart
│       │   │   │   └── widgets/
│       │   │   ├── library/
│       │   │   │   ├── library_screen.dart
│       │   │   │   ├── browse_screen.dart
│       │   │   │   └── widgets/
│       │   │   ├── streaming/
│       │   │   │   ├── streaming_screen.dart
│       │   │   │   └── widgets/
│       │   │   ├── player/
│       │   │   │   ├── player_screen.dart
│       │   │   │   ├── mini_player.dart
│       │   │   │   └── widgets/
│       │   │   ├── playlist/
│       │   │   │   ├── playlist_screen.dart
│       │   │   │   ├── create_playlist_screen.dart
│       │   │   │   └── widgets/
│       │   │   ├── settings/
│       │   │   │   ├── settings_screen.dart
│       │   │   │   └── widgets/
│       │   │   └── onboarding/
│       │   │       └── onboarding_screen.dart
│       │   │
│       │   ├── widgets/               # Reusable widgets
│       │   │   ├── common/
│       │   │   │   ├── glass_container.dart
│       │   │   │   ├── gradient_button.dart
│       │   │   │   ├── shimmer_loading.dart
│       │   │   │   └── error_widget.dart
│       │   │   ├── track/
│       │   │   │   ├── track_card.dart
│       │   │   │   ├── track_list_tile.dart
│       │   │   │   └── track_grid_item.dart
│       │   │   ├── player/
│       │   │   │   ├── audio_visualizer.dart
│       │   │   │   ├── progress_bar.dart
│       │   │   │   └── control_buttons.dart
│       │   │   └── generation/
│       │   │       ├── generation_form.dart
│       │   │       ├── parameter_slider.dart
│       │   │       └── generation_progress.dart
│       │   │
│       │   └── theme/                 # Theme configuration
│       │       ├── app_theme.dart
│       │       ├── app_colors.dart
│       │       ├── app_text_styles.dart
│       │       └── app_decorations.dart
│       │
│       └── generated/                 # Auto-generated files
│           └── (JSON serialization)
│
├── screenshots/                       # App screenshots
│   ├── home.png
│   ├── generate.png
│   ├── library.png
│   └── player.png
│
└── docs/                              # Additional documentation
    ├── ARCHITECTURE.md
    ├── API_INTEGRATION.md
    ├── CONTRIBUTING.md
    └── CHANGELOG.md
```

---

## 🎯 Architecture Overview

### Clean Architecture Layers

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (UI, Screens, Widgets, Providers)      │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│         Domain Layer                    │
│  (Entities, Use Cases, Repositories)    │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│         Data Layer                      │
│  (Models, Data Sources, Repos Impl)     │
└───────────────────────────────┬─────────┘
                                │
                  ┌─────────────▼────────────┐
                  │   External Sources       │
                  │  (Mubert API, Local DB)  │
                  └──────────────────────────┘
```

---

## 🔧 Technology Stack

### Frontend
- **Flutter**: 3.38.5+
- **Dart**: 3.9.10+
- **State Management**: Provider
- **Dependency Injection**: GetIt

### UI/UX
- **Design System**: Material 3
- **Custom Fonts**: Poppins, Inter
- **Icons**: Fluent System Icons
- **Animations**: Flutter Animate, Lottie
- **Special Effects**: Glassmorphism

### Audio
- **Playback**: just_audio
- **Background**: audio_service
- **Session**: audio_session
- **Waveforms**: audio_waveforms
- **Streams**: rxdart

### Networking
- **HTTP Client**: dio
- **REST API**: retrofit
- **Connectivity**: connectivity_plus

### Storage
- **Local DB**: Hive
- **Cache**: flutter_cache_manager
- **Paths**: path_provider

### Utilities
- **Serialization**: json_annotation
- **Immutability**: equatable
- **Functional**: dartz
- **UUID**: uuid
- **Intl**: intl

---

## 📊 Data Flow

### Track Generation Flow
```
User Input (UI)
    ↓
Generation Provider
    ↓
Generate Track UseCase
    ↓
Track Repository
    ↓
Mubert API DataSource
    ↓
Mubert API (POST /tracks)
    ↓
Track Model Response
    ↓  
Cache + Update UI
```

### Music Playback Flow
```
User Selects Track
    ↓
Player Provider
    ↓
Audio Service
    ↓
just_audio Player
    ↓
Stream URL / Local File
    ↓
Audio Output
```

---

## 🎨 Design System

### Color Scheme
```dart
Primary: #8B5CF6 (Purple 500)
Secondary: #EC4899 (Pink 500)
Accent: #3B82F6 (Blue 500)
Success: #10B981 (Green 500)
Warning: #F59E0B (Amber 500)
Error: #EF4444 (Red 500)

Background Dark: #0F1419
Surface Dark: #1E293B
Card Dark: #2D3748

Text Primary: #FFFFFF
Text Secondary: #A0AEC0
Text Disabled: #4A5568
```

### Typography
```
Headings: Poppins (Bold, SemiBold)
Body: Inter (Regular, Medium)
Accent: Poppins (Medium)
```

### Spacing Scale
```
xs: 4px
sm: 8px
md: 16px
lg: 24px
xl: 32px
xxl: 48px
```

---

## 🔐 Security Considerations

### API Credentials
- ✅ Never commit real credentials
- ✅ Use environment variables
- ✅ Implement secure storage (flutter_secure_storage)
- ✅ Rotate tokens regularly

### Data Protection
- ✅ Encrypt cached tracks
- ✅ Secure user data
- ✅ HTTPS only
- ✅ Certificate pinning (recommended)

---

## 📈 Performance Optimization

### Caching Strategy
1. **API Responses**: Cache for 5 minutes
2. **Track Metadata**: Cache indefinitely
3. **Audio Files**: Cache until expired
4. **Images**: Cache with flutter_cache_manager

### Lazy Loading
- Infinite scroll for track lists
- Pagination for API requests
- On-demand track downloads

### Memory Management
- Dispose audio players when not in use
- Clear cache periodically
- Optimize image sizes

---

## 🧪 Testing Strategy

### Unit Tests
- Models serialization/deserialization
- Use cases business logic
- Utilities and helpers

### Widget Tests
- Individual widget behavior
- User interaction flows
- State management

### Integration Tests
- API communication
- Audio playback
- End-to-end user flows

---

## 🚀 Build & Deployment

### Development
```bash
flutter run --dart-define=ENV=dev
```

### Staging
```bash
flutter build apk --release --dart-define=ENV=staging
```

### Production
```bash
flutter build apk --release --dart-define=ENV=production
flutter build appbundle --release --dart-define=ENV=production
```

---

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Primary | Min SDK 21 (Android 5.0) |
| iOS | ✅ Supported | Min iOS 12.0 |
| Web | 🔄 Beta | Limited audio features |
| Windows | 🔄 Beta | Testing required |
| macOS | 🔄 Beta | Testing required |
| Linux | 🔄 Beta | Testing required |

---

## 🎯 Development Roadmap

### Phase 1: Core Features (v1.0) ✅
- [x] Mubert API integration
- [x] Track generation (channel, text, image)
- [x] Music playback
- [x] Library browsing
- [x] Basic UI

### Phase 2: Enhanced Features (v1.1)
- [ ] Track editing
- [ ] Playlist management
- [ ] Offline mode
- [ ] Download manager
- [ ] Search & filters

### Phase 3: Social Features (v2.0)
- [ ] User profiles
- [ ] Shared playlists
- [ ] Track sharing
- [ ] Social feed
- [ ] Comments & likes

### Phase 4: Advanced AI (v2.1)
- [ ] Mood detection
- [ ] AI recommendations
- [ ] Voice commands
- [ ] Auto-playlist generation
- [ ] Smart mixing

---

## 🎓 Code Standards

### Naming Conventions
- Classes: `PascalCase`
- Functions/Variables: `camelCase`
- Constants: `SCREAMING_SNAKE_CASE`
- Files: `snake_case.dart`

### Documentation
- Public APIs must have dartdoc comments
- Complex logic needs inline comments
- README in each major directory

### Linting
- Follow `analysis_options.yaml`
- Run `flutter analyze` before commit
- Fix all warnings and errors

---

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`feature/awesome-feature`)
3. Follow code standards
4. Write tests
5. Submit pull request

---

<div align="center">

**Built with ❤️ using Flutter & Mubert AI**

</div>
