import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 1024;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            children: [
              _buildSettingsHeader('General Settings'),
              _buildSettingsTile(
                context,
                Icons.person_outline_rounded,
                'Personal Information',
                'Manage your profile data',
              ),
              _buildSettingsTile(
                context,
                Icons.notifications_none_rounded,
                'Notifications',
                'Sound, vibration & alerts',
              ),
              _buildSettingsTile(
                context,
                Icons.language_rounded,
                'Language',
                'English (US)',
              ),
              _buildSettingsHeader('Security'),
              _buildSettingsTile(
                context,
                Icons.lock_outline_rounded,
                'Privacy & Security',
                'Password, 2FA, linked apps',
              ),
              _buildSettingsTile(
                context,
                Icons.dark_mode_outlined,
                'Display Mode',
                'System Default',
                trailing: Switch(
                  value: false,
                  onChanged: (v) {},
                  activeColor: const Color(0xFF2E7D32),
                ),
              ),
              _buildSettingsHeader('Support & Legal'),
              _buildSettingsTile(
                context,
                Icons.help_outline_rounded,
                'Help Center',
                'FAQ and contact support',
              ),
              _buildSettingsTile(
                context,
                Icons.info_outline_rounded,
                'About App',
                'Version 1.0.0 (Stable)',
              ),
              const SizedBox(height: 48),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: FilledButton.icon(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Logout from Account'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 12),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF2E7D32),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, IconData icon, String title, String subtitle, {Widget? trailing}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF2E7D32), size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
        ),
        trailing: trailing ?? Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey.shade300),
        onTap: () {},
      ),
    );
  }
}
