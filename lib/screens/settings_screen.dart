import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildSettingsHeader('Account'),
          _buildSettingsTile(Icons.person_outline, 'Personal Information'),
          _buildSettingsTile(Icons.lock_outline, 'Password & Security'),
          _buildSettingsHeader('App Settings'),
          _buildSettingsTile(Icons.notifications_none, 'Notifications'),
          _buildSettingsTile(Icons.language, 'Language'),
          _buildSettingsTile(
            Icons.dark_mode_outlined,
            'Dark Mode',
            trailing: Switch(value: false, onChanged: (v) {}),
          ),
          _buildSettingsHeader('Support'),
          _buildSettingsTile(Icons.help_outline, 'Help Center'),
          _buildSettingsTile(Icons.info_outline, 'About Us'),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: OutlinedButton(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/login'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Logout'),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSettingsHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, {Widget? trailing}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}
