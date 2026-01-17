import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/track_provider.dart';
import '../../../providers/player_provider.dart';
import '../../theme/app_theme.dart';

/// Library Screen - Browse tracks
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Music Library'),
      ),
      body: Consumer<TrackProvider>(
        builder: (context, trackProvider, _) {
          if (trackProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (trackProvider.tracks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.library_music_outlined,
                    size: 64,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(height: AppTheme.spacingMD),
                  Text(
                    'No tracks yet',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingSM),
                  Text(
                    'Generate your first AI music!',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppTheme.spacingMD),
            itemCount: trackProvider.tracks.length,
            itemBuilder: (context, index) {
              final track = trackProvider.tracks[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppTheme.spacingMD),
                child: ListTile(
                  leading: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.music_note, color: Colors.white),
                  ),
                  title: Text(
                    track.displayTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${track.formattedDuration} • ${track.intensity}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.play_arrow),
                    onPressed: () {
                      final playerProvider = context.read<PlayerProvider>();
                      playerProvider.playTrack(track);
                      
                      // Show error if track can't play
                      Future.delayed(const Duration(milliseconds: 500), () {
                        if (playerProvider.error != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(playerProvider.error!),
                              backgroundColor: AppTheme.errorRed,
                              action: SnackBarAction(
                                label: 'OK',
                                textColor: Colors.white,
                                onPressed: () {},
                              ),
                            ),
                          );
                        }
                      });
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
