import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/jiosaavn_provider.dart';
import '../../../providers/player_provider.dart';
import '../../../models/jiosaavn_models.dart';
import '../../theme/app_theme.dart';

/// JioSaavn Music Browser
class JioSaavnBrowseScreen extends StatefulWidget {
  const JioSaavnBrowseScreen({super.key});

  @override
  State<JioSaavnBrowseScreen> createState() => _JioSaavnBrowseScreenState();
}

class _JioSaavnBrowseScreenState extends State<JioSaavnBrowseScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JioS aavn Music'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<JioSaavnProvider>().refresh();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppTheme.spacingMD),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search songs, artists...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    context.read<JioSaavnProvider>().clearSearch();
                  },
                ),
              ),
              onSubmitted: (query) {
                context.read<JioSaavnProvider>().searchSongs(query);
              },
            ),
          ),

          // Content
          Expanded(
            child: Consumer<JioSaavnProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading || provider.isSearching) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.error != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(provider.error!),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => provider.refresh(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final songs = provider.lastQuery.isNotEmpty
                    ? provider.searchResults
                    : provider.trendingSongs;

                if (songs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.music_note_outlined,
                          size: 64,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No songs found',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(AppTheme.spacingMD),
                      child: Text(
                        provider.lastQuery.isNotEmpty
                            ? 'Search Results (${songs.length})'
                            : 'Trending Songs',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: songs.length,
                        itemBuilder: (context, index) {
                          return _buildSongTile(context, songs[index]);
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSongTile(BuildContext context, JioSaavnSong song) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMD,
        vertical: AppTheme.spacingSM,
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            song.image,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.music_note, color: Colors.white),
            ),
          ),
        ),
        title: Text(
          song.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              song.primaryArtists,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              '${song.formattedDuration} • ${song.album}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Favorite
            Consumer<JioSaavnProvider>(
              builder: (context, provider, _) {
                final isFav = provider.isFavorite(song.id);
                return IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : null,
                  ),
                  onPressed: () => provider.toggleFavorite(song),
                );
              },
            ),
            // Play
            IconButton(
              icon: const Icon(Icons.play_arrow),
              onPressed: () => _playSong(context, song),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _playSong(BuildContext context, JioSaavnSong song) async {
    try {
      // Show loading
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Loading song...'),
          duration: Duration(seconds: 1),
        ),
      );

      // Get URL
      final url = song.bestQualityUrl;
      if (url == null || url.isEmpty) {
        throw Exception('Song URL not available');
      }

      // Play
      final audioService = context.read<PlayerProvider>();
      await audioService.service.playJioSaavnSong(url);

      // Show success
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Playing: ${song.name}'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppTheme.errorRed,
          ),
        );
      }
    }
  }
}
