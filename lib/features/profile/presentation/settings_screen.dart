import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_manager.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _marketingEmails = true;
  bool _pushNotifications = false;
  String _selectedLanguage = 'English (US)';
  String _selectedRegion = 'New York, USA';

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: const Text('SELECT LANGUAGE', style: TextStyle(letterSpacing: 2.0, fontSize: 16, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['English (US)', 'French (FR)', 'Spanish (ES)', 'German (DE)'].map((lang) {
            return ListTile(
              title: Text(lang),
              trailing: _selectedLanguage == lang ? const Icon(Icons.check, color: AppTheme.primaryGold) : null,
              onTap: () {
                setState(() => _selectedLanguage = lang);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showRegionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('SELECT REGION', style: TextStyle(letterSpacing: 2.0, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ...['New York, USA', 'London, UK', 'Paris, France', 'Dubai, UAE'].map((region) {
              return ListTile(
                title: Text(region),
                trailing: _selectedRegion == region ? const Icon(Icons.check, color: AppTheme.primaryGold) : null,
                onTap: () {
                  setState(() => _selectedRegion = region);
                  Navigator.pop(context);
                },
              );
            }).toList(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SETTINGS', style: TextStyle(letterSpacing: 2.0, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildSettingToggle(
              'Dark Mode', 
              Icons.dark_mode_outlined, 
              ThemeManager.isDarkMode, 
              (val) => ThemeManager.toggleTheme(),
            ),
            _buildSettingToggle(
              'Marketing Emails', 
              Icons.email_outlined, 
              _marketingEmails, 
              (val) => setState(() => _marketingEmails = val),
            ),
            _buildSettingToggle(
              'Push Notifications', 
              Icons.notifications_active_outlined, 
              _pushNotifications, 
              (val) => setState(() => _pushNotifications = val),
            ),
            const SizedBox(height: 12),
            _buildSettingItem('Language', Icons.language, _selectedLanguage, onTap: _showLanguageDialog),
            _buildSettingItem('Region', Icons.public, _selectedRegion, onTap: _showRegionSheet),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingToggle(String title, IconData icon, bool value, Function(bool) onChanged) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryGold),
        title: Text(
          title, 
          style: TextStyle(fontWeight: FontWeight.w600, color: onSurface),
        ),
        trailing: title == 'Dark Mode' 
          ? ValueListenableBuilder<ThemeMode>(
              valueListenable: ThemeManager.themeNotifier,
              builder: (context, mode, child) {
                return Switch(
                  value: mode == ThemeMode.dark,
                  onChanged: onChanged,
                  activeTrackColor: AppTheme.primaryGold,
                  activeColor: Colors.white,
                  inactiveTrackColor: isDarkMode ? Colors.white10 : Colors.black.withOpacity(0.05),
                );
              },
            )
          : Switch(
              value: value,
              onChanged: onChanged,
              activeTrackColor: AppTheme.primaryGold,
              activeColor: Colors.white,
              inactiveTrackColor: isDarkMode ? Colors.white10 : Colors.black.withOpacity(0.05),
            ),
      ),
    );
  }

  Widget _buildSettingItem(String title, IconData icon, String trailing, {required VoidCallback onTap}) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryGold),
        title: Text(
          title, 
          style: TextStyle(fontWeight: FontWeight.w600, color: onSurface),
        ),
        trailing: Text(
          trailing, 
          style: TextStyle(
            color: onSurface.withOpacity(0.5), 
            fontWeight: FontWeight.bold, 
            fontSize: 12,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
