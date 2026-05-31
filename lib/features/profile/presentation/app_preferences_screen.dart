import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

class AppPreferencesScreen extends StatefulWidget {
  const AppPreferencesScreen({super.key});

  @override
  State<AppPreferencesScreen> createState() => _AppPreferencesScreenState();
}

class _AppPreferencesScreenState extends State<AppPreferencesScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _faceId = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSectionTitle('Notifications'),
          _buildSwitchTile('Push Notifications', _pushNotifications, (v) => setState(() => _pushNotifications = v)),
          _buildSwitchTile('Email Notifications', _emailNotifications, (v) => setState(() => _emailNotifications = v)),
          const SizedBox(height: 32),
          _buildSectionTitle('Security'),
          _buildSwitchTile('Face ID / Touch ID', _faceId, (v) => setState(() => _faceId = v)),
          _buildListTile('Change Password', Icons.lock_outline_rounded, () {}),
          _buildListTile('Two-Factor Authentication', Icons.security_rounded, () {}),
          const SizedBox(height: 32),
          _buildSectionTitle('General'),
          _buildListTile('Language', Icons.language_rounded, () {}, trailing: 'English'),
          _buildListTile('Currency', Icons.monetization_on_outlined, () {}, trailing: 'USD'),
          const SizedBox(height: 32),
          _buildSectionTitle('Danger Zone'),
          _buildListTile('Delete Account', Icons.delete_outline_rounded, () {}, color: AppColors.error),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textSecondary)),
    );
  }

  Widget _buildSwitchTile(String title, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }

  Widget _buildListTile(String title, IconData icon, VoidCallback onTap, {String? trailing, Color? color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: color ?? AppColors.textPrimary, size: 22),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: color)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailing != null) Text(trailing, style: const TextStyle(color: AppColors.textHint, fontSize: 14)),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textHint),
          ],
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}
