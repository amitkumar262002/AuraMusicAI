import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/track_provider.dart';
import '../../../providers/playlist_provider.dart';
import '../../../providers/player_provider.dart';
import '../../../models/track_model.dart';
import '../../theme/app_theme.dart';
import '../jiosaavn/jiosaavn_browse_screen.dart';

/// Home Screen - Main dashboard
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TrackProvider>().loadTracks();
      context.read<PlaylistProvider>().refreshPlaylists();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          _buildAppBar(context),
          
          // Welcome Section
          _buildWelcomeSection(context),
          
          // Categories
          _buildCategoriesSection(context),
          
          // Recent Generations
          _buildRecentTracksSection(context),
          
          // Popular Channels
          _buildPopularChannelsSection(context),
        ],
      ),
    );
  }

  /// Build App Bar
  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      snap: true,
      expandedHeight: 120,
      backgroundColor: AppTheme.backgroundDark,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.primaryPurple.withOpacity(0.3),
                AppTheme.backgroundDark,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'AuraMusixAI',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'AI-Powered Music Generation',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppTheme.primaryGradient,
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Build Welcome Section
  Widget _buildWelcomeSection(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(AppTheme.radiusLG),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryPurple.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: const EdgeInsets.all(AppTheme.spacingLG),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.music_note,
                color: Colors.white,
                size: 32,
              ),
              const SizedBox(height: AppTheme.spacingMD),
              Text(
                'Create Your Perfect Sound',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppTheme.spacingSM),
              Text(
                'Generate unique AI music from text, images, or explore curated channels',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build Categories Section
  Widget _buildCategoriesSection(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTheme.spacingMD),
            child: Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMD),
              children: [
                _buildQuickActionCard(
                  context,
                  'JioSaavn Music',
                  Icons.music_video,
                  Colors.orange,
                  () => _navigateToJioSaavn(context),
                ),
                _buildQuickActionCard(
                  context,
                  'Text to Music',
                  Icons.text_fields,
                  AppTheme.primaryPurple,
                  () => _navigateToGenerate(context, 0),
                ),
                _buildQuickActionCard(
                  context,
                  'Image to Music',
                  Icons.image,
                  AppTheme.secondaryPink,
                  () => _navigateToGenerate(context, 1),
                ),
                _buildQuickActionCard(
                  context,
                  'Browse Library',
                  Icons.library_music,
                  AppTheme.accentBlue,
                  () => _navigateToLibrary(context),
                ),
                _buildQuickActionCard(
                  context,
                  'Streaming',
                  Icons.radio,
                  AppTheme.successGreen,
                  () => _navigateToGenerate(context, 2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build Quick Action Card
  Widget _buildQuick ActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: AppTheme.spacingMD),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppTheme.radiusLG),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: AppTheme.spacingSM),
            Text(
              title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Build Recent Tracks Section
  Widget _buildRecentTracksSection(BuildContext context) {
    return Consumer<TrackProvider>(
      builder: (context, trackProvider, _) {
        if (trackProvider.recentTracks.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox());
        }

        return SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMD),
                child: Text(
                  'Recent Generations',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMD),
                  itemCount: trackProvider.recentTracks.length,
                  itemBuilder: (context, index) {
                    return _buildTrackCard(context, trackProvider.recentTracks[index]);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Build Track Card
  Widget _buildTrackCard(BuildContext context, TrackModel track) {
    return GestureDetector(
      onTap: () => _playTrack(context, track),
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: AppTheme.spacingMD),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppTheme.radiusLG),
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.music_note,
                  color: Colors.white,
                  size: 48,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.displayTitle,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    track.formattedDuration,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build Popular Channels Section
  Widget _buildPopularChannelsSection(BuildContext context) {
    return Consumer<PlaylistProvider>(
      builder: (context, playlistProvider, _) {
        if (playlistProvider.channels.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox());
        }

        final popular = playlistProvider.channels.take(10).toList();

        return SliverPadding(
          padding: const EdgeInsets.all(AppTheme.spacingMD),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppTheme.spacingMD,
              crossAxisSpacing: AppTheme.spacingMD,
              childAspectRatio: 1.5,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return _buildChannelCard(context, popular[index]);
              },
              childCount: popular.length,
            ),
          ),
        );
      },
    );
  }

  /// Build Channel Card
  Widget _buildChannelCard(BuildContext context, channel) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
      ),
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            channel.channel,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            channel.category,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // Navigation helpers
  void _navigateToJioSaavn(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const JioSaavnBrowseScreen(),
      ),
    );
  }

  void _navigateToGenerate(BuildContext context, int tab) {
    // Will navigate to generate screen
  }

  void _navigateToLibrary(BuildContext context) {
    // Will navigate to library screen
  }

  void _playTrack(BuildContext context, TrackModel track) {
    context.read<PlayerProvider>().playTrack(track);
  }
}
