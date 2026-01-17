import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../config/mubert_config.dart';
import '../../theme/app_theme.dart';

/// Settings Screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Theme Section
          _buildSection(
            context,
            'Appearance',
            [
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, _) {
                  return SwitchListTile(
                    title: const Text('Dark Mode'),
                    subtitle: const Text('Use dark theme'),
                    value: themeProvider.isDarkMode,
                    onChanged: (_) => themeProvider.toggleTheme(),
                  );
                },
              ),
            ],
          ),
          
          // API Section
          _buildSection(
            context,
            'API Configuration',
            [
              ListTile(
                title: const Text('API Status'),
                subtitle: Text(
                  MubertConfig.isConfigured
                      ? 'API Configured ✓'
                      : 'API Not Configured ✗',
                  style: TextStyle(
                    color: MubertConfig.isConfigured
                        ? AppTheme.successGreen
                        : AppTheme.errorRed,
                  ),
                ),
                trailing: Icon(
                  MubertConfig.isConfigured ? Icons.check_circle : Icons.error,
                  color: MubertConfig.isConfigured
                      ? AppTheme.successGreen
                      : AppTheme.errorRed,
                ),
              ),
              if (!MubertConfig.isConfigured)
                Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingMD),
                  child: Text(
                    'Please configure your Mubert API credentials in mubert_config.dart',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.errorRed,
                    ),
                  ),
                ),
            ],
          ),
          
          // About Section
          _buildSection(
            context,
            'About',
            [
              const ListTile(
                title: Text('Version'),
                subtitle: Text('1.0.0'),
              ),
              const ListTile(
                title: Text('AuraMusixAI'),
                subtitle: Text('AI-Powered Music Generation & Streaming'),
              ),
              ListTile(
                title: const Text('Documentation'),
                trailing: const Icon(Icons.open_in_new),
                onTap: () {
                  // Open documentation
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppTheme.spacingMD),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.primaryPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...children,
        const Divider(),
      ],
    );
  }
}
