import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/track_provider.dart';
import '../../theme/app_theme.dart';

/// Generate Screen - AI Music Generation
class GenerateScreen extends StatefulWidget {
  const GenerateScreen({super.key});

  @override
  State<GenerateScreen> createState() => _GenerateScreenState();
}

class _GenerateScreenState extends State<GenerateScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _promptController = TextEditingController();
  int _duration = 60;
  String _intensity = 'high';
  String _mode = 'track';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generate AI Music'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.text_fields), text: 'Text'),
            Tab(icon: Icon(Icons.image), text: 'Image'),
            Tab(icon: Icon(Icons.radio), text: 'Channel'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTextToMusicTab(),
          _buildImageToMusicTab(),
          _buildChannelTab(),
        ],
      ),
    );
  }

  Widget _buildTextToMusicTab() {
    return Consumer<TrackProvider>(
      builder: (context, trackProvider, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.spacingMD),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Prompt Input
              TextField(
                controller: _promptController,
                maxLines: 4,
                maxLength: 200,
                decoration: const InputDecoration(
                  labelText: 'Describe your music',
                  hintText: 'e.g., "Upbeat electronic dance music with heavy bass"',
                ),
              ),
              const SizedBox(height: AppTheme.spacingLG),

              // Duration Slider
              Text('Duration: ${_duration}s', style: Theme.of(context).textTheme.titleMedium),
              Slider(
                value: _duration.toDouble(),
                min: 15,
                max: 300,
                divisions: 57,
                label: '${_duration}s',
                onChanged: (value) => setState(() => _duration = value.toInt()),
              ),
              const SizedBox(height: AppTheme.spacingMD),

              // Intensity
              Text('Intensity', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppTheme.spacingSM),
              Wrap(
                spacing: 8,
                children: ['low', 'medium', 'high'].map((intensity) {
                  return ChoiceChip(
                    label: Text(intensity.toUpperCase()),
                    selected: _intensity == intensity,
                    onSelected: (selected) {
                      if (selected) setState(() => _intensity = intensity);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppTheme.spacingMD),

              // Mode
              Text('Mode', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppTheme.spacingSM),
              Wrap(
                spacing: 8,
                children: ['track', 'loop', 'jingle'].map((mode) {
                  return ChoiceChip(
                    label: Text(mode.toUpperCase()),
                    selected: _mode == mode,
                    onSelected: (selected) {
                      if (selected) setState(() => _mode = mode);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppTheme.spacingXL),

              // Generate Button
              if (trackProvider.isGenerating)
                Column(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: AppTheme.spacingMD),
                    Text(
                      'Generating your music...',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                )
              else
                ElevatedButton.icon(
                  onPressed: _generateFromText,
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Generate Music'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(AppTheme.spacingLG),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImageToMusicTab() {
    return const Center(
      child: Text('Image-to-Music\nComing Soon', textAlign: TextAlign.center),
    );
  }

  Widget _buildChannelTab() {
    return const Center(
      child: Text('Channel Generation\nComing Soon', textAlign: TextAlign.center),
    );
  }

  Future<void> _generateFromText() async {
    if (_promptController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a description')),
      );
      return;
    }

    final track = await context.read<TrackProvider>().generateFromText(
      prompt: _promptController.text,
      duration: _duration,
      intensity: _intensity,
      mode: _mode,
    );

    if (track != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Music generated successfully!')),
      );
      _promptController.clear();
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Generation failed. Check your API credentials.')),
      );
    }
  }
}
