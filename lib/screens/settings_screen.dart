import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ResponsiveWrapper(
          maxWidth: 600,
          child: Column(
            children: [
              _buildSettingsGroup('App Settings', [
                _buildSettingsTile(Icons.notifications_none_rounded, 'Notifications', true),
                _buildSettingsTile(Icons.dark_mode_outlined, 'Dark Mode', false),
                _buildSettingsTile(Icons.language_rounded, 'Language', null, subtitle: 'English (US)'),
              ]),
              const SizedBox(height: 24),
              _buildSettingsGroup('Security', [
                _buildSettingsTile(Icons.lock_outline_rounded, 'Change Password', null),
                _buildSettingsTile(Icons.fingerprint_rounded, 'Biometric Lock', true),
              ]),
              const SizedBox(height: 24),
              _buildSettingsGroup('Support', [
                _buildSettingsTile(Icons.help_outline_rounded, 'Help Center', null),
                _buildSettingsTile(Icons.info_outline_rounded, 'About App', null, subtitle: 'v1.0.0'),
              ]),
              const SizedBox(height: 48),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: FarmerButton(
                  text: 'Logout',
                  color: Colors.red.shade800,
                  onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 12),
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary, letterSpacing: 1.2),
          ),
        ),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: Colors.grey.shade100),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, bool? value, {String? subtitle}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: value != null 
        ? Switch(value: value, onChanged: (v) {}, activeColor: AppColors.primary)
        : const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
    );
  }
}
