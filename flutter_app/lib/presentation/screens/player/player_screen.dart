import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/player_provider.dart';
import '../../theme/app_theme.dart';

/// Player Screen - Full music player
class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Playing'),
      ),
      body: Consumer<PlayerProvider>(
        builder: (context, playerProvider, _) {
          final track = playerProvider.currentTrack;
          
          if (track == null) {
            return const Center(
              child: Text('No track playing'),
            );
          }

          return Column(
            children: [
              const Spacer(),
              
              // Album Art
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLG),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryPurple.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.music_note,
                  size: 100,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: AppTheme.spacingXL),
              
              // Track Info
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLG),
                child: Column(
                  children: [
                    Text(
                      track.displayTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppTheme.spacingSM),
                    Text(
                      track.displaySubtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppTheme.spacingXL),
              
              // Progress Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLG),
                child: Column(
                  children: [
                    Slider(
                      value: playerProvider.progress,
                      onChanged: (value) {
                        final duration = playerProvider.duration;
                        final position = Duration(
                          milliseconds: (duration.inMilliseconds * value).toInt(),
                        );
                        playerProvider.seek(position);
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMD),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            playerProvider.positionText,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            playerProvider.durationText,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppTheme.spacingXL),
              
              // Playback Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.replay_10),
                    iconSize: 32,
                    onPressed: () => playerProvider.seekBackward(),
                  ),
                  const SizedBox(width: AppTheme.spacingLG),
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryPurple.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(
                        playerProvider.isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                      ),
                      iconSize: 48,
                      onPressed: () => playerProvider.togglePlayPause(),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingLG),
                  IconButton(
                    icon: const Icon(Icons.forward_10),
                    iconSize: 32,
                    onPressed: () => playerProvider.seekForward(),
                  ),
                ],
              ),
              
              const Spacer(),
            ],
          );
        },
      ),
    );
  }
}
