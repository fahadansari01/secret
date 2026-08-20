import 'package:flutter/material.dart';
import 'package:secret/app_setting/privacy_policy/privacy_policy_screen.dart';
import 'package:secret/app_setting/privacy_policy/ptivact_setting.dart';
import 'package:secret/app_setting/report_problem/report_problem_screen.dart';
import 'package:secret/app_setting/terms_of_service/terms_of_service_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

import '../manage_subscription/manage_subscription_screen.dart';
import '../profile_screen/profile/edit_profile_screen.dart';
import 'change_setting/change_setting_screen.dart';
import 'contact_support/contact_support_screen.dart';
import 'faq/faq_screen.dart';



/// Settings Screen for GulfWant
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _autoSaveEnabled = true;
  bool _offlineModeEnabled = false;
  String _selectedLanguage = 'English';
  String _selectedTheme = 'Light';

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'ar', 'name': 'العربية'},
    {'code': 'ur', 'name': 'اردو'},
    {'code': 'hi', 'name': 'हिन्दी'},
    {'code': 'fr', 'name': 'Français'},
  ];

  final List<String> _themes = ['Light', 'Dark', 'System Default'];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF077D38),
        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Reset all settings to default
              setState(() {
                _notificationsEnabled = true;
                _darkModeEnabled = false;
                _autoSaveEnabled = true;
                _offlineModeEnabled = false;
                _selectedLanguage = 'English';
                _selectedTheme = 'Light';
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Settings reset to default'),
                  backgroundColor: Color(0xFF077D38),
                ),
              );
            },
            icon: const Icon(Icons.restore, color: Colors.white),
            tooltip: 'Reset to Default',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            _buildProfileSection(theme, isSmallScreen),

            const SizedBox(height: 20),

            // Settings Sections
            _buildSettingsCard(
              title: 'App Settings',
              icon: Icons.settings,
              children: [
                _buildSwitchTile(
                  title: 'Enable Notifications',
                  subtitle: 'Receive notifications about your CV status',
                  value: _notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _notificationsEnabled = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Dark Mode',
                  subtitle: 'Use dark theme in the app',
                  value: _darkModeEnabled,
                  onChanged: (value) {
                    setState(() {
                      _darkModeEnabled = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Auto Save',
                  subtitle: 'Automatically save your CV changes',
                  value: _autoSaveEnabled,
                  onChanged: (value) {
                    setState(() {
                      _autoSaveEnabled = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Offline Mode',
                  subtitle: 'Access your CVs without internet',
                  value: _offlineModeEnabled,
                  onChanged: (value) {
                    setState(() {
                      _offlineModeEnabled = value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildSettingsCard(
              title: 'Preferences',
              icon: Icons.settings_outlined,
              children: [
                _buildDropdownTile(
                  title: 'Language',
                  subtitle: 'Select your preferred language',
                  value: _selectedLanguage,
                  items: _languages.map((lang) {
                    return DropdownMenuItem(
                      value: lang['name'],
                      child: Text(lang['name']!),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedLanguage = value!;
                    });
                  },
                ),
                _buildDivider(),
                _buildDropdownTile(
                  title: 'Theme',
                  subtitle: 'Choose app theme',
                  value: _selectedTheme,
                  items: _themes.map((theme) {
                    return DropdownMenuItem(
                      value: theme,
                      child: Text(theme),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedTheme = value!;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildSettingsCard(
              title: 'Account',
              icon: Icons.account_circle,
              children: [
                _buildActionTile(
                  title: 'Edit Profile',
                  subtitle: 'Update your personal information',
                  icon: Icons.person,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>EditProfileScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Change Password',
                  subtitle: 'Update your password',
                  icon: Icons.lock,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChangePasswordScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Privacy Settings',
                  subtitle: 'Manage your privacy preferences',
                  icon: Icons.privacy_tip,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>PrivacySettingsScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Manage Subscriptions',
                  subtitle: 'View and manage your subscriptions',
                  icon: Icons.subscriptions,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ManageSubscriptionScreen()),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildSettingsCard(
              title: 'Data & Storage',
              icon: Icons.storage,
              children: [
                _buildActionTile(
                  title: 'Clear Cache',
                  subtitle: 'Free up storage space',
                  icon: Icons.clear_all,
                  onTap: () {
                    _showConfirmationDialog(
                      title: 'Clear Cache',
                      message: 'Are you sure you want to clear all cached data?',
                      onConfirm: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Cache cleared successfully'),
                            backgroundColor: Color(0xFF077D38),
                          ),
                        );
                      },
                    );
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Export Data',
                  subtitle: 'Export all your CV data',
                  icon: Icons.download,
                  onTap: () {
                    // Implement export
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Export started'),
                        backgroundColor: Color(0xFF077D38),
                      ),
                    );
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Storage Usage',
                  subtitle: 'View your storage usage',
                  icon: Icons.data_usage,
                  onTap: () {
                    // Navigate to storage usage
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildSettingsCard(
              title: 'Support',
              icon: Icons.help,
              children: [
                _buildActionTile(
                  title: 'FAQ',
                  subtitle: 'Frequently asked questions',
                  icon: Icons.question_answer,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>FAQScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Contact Support',
                  subtitle: 'Get help from our support team',
                  icon: Icons.support_agent,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ContactSupportScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Report a Problem',
                  subtitle: 'Report bugs or issues',
                  icon: Icons.report_problem,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ReportProblemScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Rate Us',
                  subtitle: 'Rate the app on the store',
                  icon: Icons.star,
                  onTap: () {
                    // Navigate to store rating
                    _launchUrl('https://play.google.com/store/apps/details?id=com.gulfwant.app');
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildSettingsCard(
              title: 'About',
              icon: Icons.info,
              children: [
                _buildAboutTile(),
                _buildDivider(),
                _buildActionTile(
                  title: 'Terms of Service',
                  subtitle: 'Read our terms and conditions',
                  icon: Icons.description,
                  onTap: () {
                    Navigator.push(context,  MaterialPageRoute(builder: (context) => const TermsOfServiceScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Privacy Policy',
                  subtitle: 'Read our privacy policy',
                  icon: Icons.privacy_tip,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>PrivacyPolicyScreen()));
                  },
                ),
                _buildDivider(),
                _buildActionTile(
                  title: 'Share App',
                  subtitle: 'Share GulfWant with friends',
                  icon: Icons.share,
                  onTap: _shareApp,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Sign Out Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  _showConfirmationDialog(
                    title: 'Sign Out',
                    message: 'Are you sure you want to sign out?',
                    isDestructive: true,
                    onConfirm: () {
                      // Implement sign out
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text(
                  'Sign Out',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Version
            Center(
              child: Text(
                'Version 1.0.0',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(ThemeData theme, bool isSmallScreen) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: isSmallScreen ? 30 : 40,
            backgroundColor: const Color(0xFF077D38).withValues(alpha: 0.1),
            child: const Icon(
              Icons.person,
              color: Color(0xFF077D38),
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                Text(
                  'john.doe@email.com',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 12 : 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF077D38).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Premium Plan',
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF077D38),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              // Navigate to edit profile
            },
            icon: const Icon(
              Icons.edit,
              color: Color(0xFF077D38),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xFF077D38),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1A1A1A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: const Color(0xFF077D38),
      ),
    );
  }

  Widget _buildDropdownTile({
    required String title,
    required String subtitle,
    required String value,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1A1A1A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: DropdownButton<String>(
        value: value,
        items: items,
        onChanged: onChanged,
        underline: const SizedBox(),
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF077D38),
        ),
        icon: const Icon(
          Icons.arrow_drop_down,
          color: Color(0xFF077D38),
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(
        icon,
        color: const Color(0xFF077D38),
        size: 24,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1A1A1A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: Color(0xFF999999),
      ),
      onTap: onTap,
    );
  }

  Widget _buildAboutTile() {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF077D38).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.description,
          color: Color(0xFF077D38),
          size: 20,
        ),
      ),
      title: const Text(
        'GulfWant',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1A1A1A),
        ),
      ),
      subtitle: const Text(
        'Professional CV Builder & Visa Check',
        style: TextStyle(
          fontSize: 12,
          color: Color(0xFF999999),
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: Color(0xFF999999),
      ),
      onTap: () {
        _showAboutDialog();
      },
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 16,
      endIndent: 16,
      color: Color(0xFFF0F0F0),
    );
  }

  void _showConfirmationDialog({
    required String title,
    required String message,
    bool isDestructive = false,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF666666),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDestructive ? Colors.red : const Color(0xFF077D38),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(isDestructive ? 'Confirm' : 'Yes'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF077D38).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.description,
                color: Color(0xFF077D38),
              ),
            ),
            const SizedBox(width: 12),
            const Text('About GulfWant'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'GulfWant v1.0.0',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Professional CV Builder & Visa Check App\n'
                  'Build standout CVs and check visa status\n'
                  'for Gulf countries and beyond.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            SizedBox(height: 16),
            Text(
              '© 2026 GulfWant. All rights reserved.',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF999999),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(
                color: Color(0xFF077D38),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open: $url'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _shareApp() async {
    try {
      await Share.share(
        'Check out GulfWant - Professional CV Builder & Visa Check App!\n\n'
            'Create stunning CVs and check visa status easily.\n'
            'Download now: https://gulfwant.com/download',
        subject: 'GulfWant - CV Builder & Visa Check',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not share app'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}