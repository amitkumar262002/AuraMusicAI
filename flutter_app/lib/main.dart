import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dynamic_color/dynamic_color.dart';

import 'config/mubert_config.dart';
import 'providers/track_provider.dart';
import 'providers/player_provider.dart';
import 'providers/playlist_provider.dart';
import 'providers/theme_provider.dart';
import 'services/mubert_service.dart';
import 'services/audio_service.dart';
import 'services/cache_service.dart';
import 'providers/jiosaavn_provider.dart';
import 'services/jiosaavn_service.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/generate/generate_screen.dart';
import 'presentation/screens/library/library_screen.dart';
import 'presentation/screens/player/player_screen.dart';
import 'presentation/screens/settings/settings_screen.dart';
import 'presentation/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Initialize Hive for local storage
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('tracks');
  await Hive.openBox('playlists');
  await Hive.openBox('cache');

  // Initialize services
  final mubertService = MubertService();
  final jioSaavnService = JioSaavnService();
  final audioService = AudioService();
  final cacheService = CacheService();

  runApp(
    MultiProvider(
      providers: [
        // Services
        Provider<MubertService>.value(value: mubertService),
        Provider<JioSaavnService>.value(value: jioSaavnService),
        Provider<AudioService>.value(value: audioService),
        Provider<CacheService>.value(value: cacheService),
        
        // Providers
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (_) => TrackProvider(mubertService, cacheService),
        ),
        ChangeNotifierProvider(
          create: (_) => PlayerProvider(audioService),
        ),
        ChangeNotifierProvider(
          create: (_) => PlaylistProvider(mubertService, cacheService),
        ),
        ChangeNotifierProvider(
          create: (_) => JioSaavnProvider(jioSaavnService),
        ),
      ],
      child: const AuraMusixAI(),
    ),
  );
}

class AuraMusixAI extends StatelessWidget {
  const AuraMusixAI({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return DynamicColorBuilder(
          builder: (lightColorScheme, darkColorScheme) {
            return MaterialApp(
              title: 'AuraMusixAI',
              debugShowCheckedModeBanner: false,
              themeMode: themeProvider.themeMode,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme(darkColorScheme),
              home: const MainNavigationScreen(),
            );
          },
        );
      },
    );
  }
}

/// Main Navigation Screen with Bottom Navigation
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    GenerateScreen(),
    LibraryScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.grey[900]!,
              Colors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          backgroundColor: Colors.transparent,
          indicatorColor: Colors.purple.withOpacity(0.3),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'Generate',
            ),
            NavigationDestination(
              icon: Icon(Icons.library_music_outlined),
              selectedIcon: Icon(Icons.library_music),
              label: 'Library',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
      floatingActionButton: Consumer<PlayerProvider>(
        builder: (context, playerProvider, _) {
          if (playerProvider.currentTrack == null) return const SizedBox();
          
          return FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PlayerScreen(),
                ),
              );
            },
            backgroundColor: Colors.purple,
            child: const Icon(Icons.music_note),
          );
        },
      ),
    );
  }
}
