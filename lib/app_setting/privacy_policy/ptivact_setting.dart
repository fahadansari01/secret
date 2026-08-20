import 'package:flutter/material.dart';

/// Privacy Settings Screen for GulfWant
class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  // Privacy Settings
  bool _profileVisibility = true;
  bool _showEmail = true;
  bool _showPhone = false;
  bool _showLocation = false;
  bool _activityStatus = true;
  bool _readReceipts = true;
  bool _dataCollection = true;
  bool _personalizedAds = false;
  bool _thirdPartySharing = false;
  bool _analyticsEnabled = true;
  bool _twoFactorAuth = false;
  bool _biometricLogin = false;

  // Data Management
  final bool _downloadDataRequested = false;
  final bool _accountDeletionRequested = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF077D38),
        title: const Text(
          'Privacy Settings',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _resetSettings();
            },
            icon: const Icon(Icons.restore_outlined, color: Colors.white),
            tooltip: 'Reset to Default',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF077D38),
                    Color(0xFF0A9D46),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.privacy_tip,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Privacy Controls',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Manage your privacy preferences',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Profile Visibility
            _buildSettingsCard(
              title: 'Profile Visibility',
              icon: Icons.visibility_outlined,
              children: [
                _buildSwitchTile(
                  title: 'Profile Visibility',
                  subtitle: 'Make your profile visible to others',
                  value: _profileVisibility,
                  onChanged: (value) {
                    setState(() {
                      _profileVisibility = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Show Email',
                  subtitle: 'Display email on your profile',
                  value: _showEmail,
                  onChanged: (value) {
                    setState(() {
                      _showEmail = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Show Phone Number',
                  subtitle: 'Display phone number on your profile',
                  value: _showPhone,
                  onChanged: (value) {
                    setState(() {
                      _showPhone = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Show Location',
                  subtitle: 'Display your location on profile',
                  value: _showLocation,
                  onChanged: (value) {
                    setState(() {
                      _showLocation = value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Activity & Status
            _buildSettingsCard(
              title: 'Activity & Status',
              icon: Icons.circle_outlined,
              children: [
                _buildSwitchTile(
                  title: 'Activity Status',
                  subtitle: 'Show when you\'re active on the app',
                  value: _activityStatus,
                  onChanged: (value) {
                    setState(() {
                      _activityStatus = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Read Receipts',
                  subtitle: 'Show when you\'ve read messages',
                  value: _readReceipts,
                  onChanged: (value) {
                    setState(() {
                      _readReceipts = value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Data & Analytics
            _buildSettingsCard(
              title: 'Data & Analytics',
              icon: Icons.analytics_outlined,
              children: [
                _buildSwitchTile(
                  title: 'Data Collection',
                  subtitle: 'Allow app to collect usage data',
                  value: _dataCollection,
                  onChanged: (value) {
                    setState(() {
                      _dataCollection = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Personalized Ads',
                  subtitle: 'Show ads based on your activity',
                  value: _personalizedAds,
                  onChanged: (value) {
                    setState(() {
                      _personalizedAds = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Third-Party Sharing',
                  subtitle: 'Allow sharing data with partners',
                  value: _thirdPartySharing,
                  onChanged: (value) {
                    setState(() {
                      _thirdPartySharing = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Analytics',
                  subtitle: 'Help improve the app with analytics',
                  value: _analyticsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _analyticsEnabled = value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Security
            _buildSettingsCard(
              title: 'Security',
              icon: Icons.security_outlined,
              children: [
                _buildSwitchTile(
                  title: 'Two-Factor Authentication',
                  subtitle: 'Extra security layer for your account',
                  value: _twoFactorAuth,
                  onChanged: (value) {
                    setState(() {
                      _twoFactorAuth = value;
                    });
                  },
                ),
                _buildDivider(),
                _buildSwitchTile(
                  title: 'Biometric Login',
                  subtitle: 'Use fingerprint or face recognition',
                  value: _biometricLogin,
                  onChanged: (value) {
                    setState(() {
                      _biometricLogin = value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Data Management
            Container(
              padding: const EdgeInsets.all(16),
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
                  Row(
                    children: [
                      const Icon(
                        Icons.folder_outlined,
                        color: Color(0xFF077D38),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Data Management',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildActionTile(
                    title: 'Download My Data',
                    subtitle: 'Get a copy of all your data',
                    icon: Icons.download_outlined,
                    color: Colors.blue,
                    onTap: () {
                      _showDataDownloadDialog();
                    },
                  ),
                  _buildDivider(),
                  _buildActionTile(
                    title: 'Clear App Cache',
                    subtitle: 'Free up storage space',
                    icon: Icons.clear_all_outlined,
                    color: Colors.orange,
                    onTap: () {
                      _showClearCacheDialog();
                    },
                  ),
                  _buildDivider(),
                  _buildActionTile(
                    title: 'Delete Account',
                    subtitle: 'Permanently delete your account and data',
                    icon: Icons.delete_forever_outlined,
                    color: Colors.red,
                    isDestructive: true,
                    onTap: () {
                      _showDeleteAccountDialog();
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Data Usage Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.blue[100]!,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.blue[700],
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Data Protection',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your data is encrypted and stored securely. We never share your personal information without your consent.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _saveSettings();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF077D38),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Save Settings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Row(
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
          const SizedBox(height: 12),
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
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
      dense: true,
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : color,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isDestructive ? Colors.red : const Color(0xFF1A1A1A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: isDestructive ? Colors.red : Colors.grey[400],
      ),
      onTap: onTap,
      dense: true,
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      color: Color(0xFFF0F0F0),
    );
  }

  void _resetSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Reset Settings'),
        content: const Text('Are you sure you want to reset all privacy settings to default?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _profileVisibility = true;
                _showEmail = true;
                _showPhone = false;
                _showLocation = false;
                _activityStatus = true;
                _readReceipts = true;
                _dataCollection = true;
                _personalizedAds = false;
                _thirdPartySharing = false;
                _analyticsEnabled = true;
                _twoFactorAuth = false;
                _biometricLogin = false;
              });
              Navigator.pop(context);
              _showSuccessSnackbar('Settings reset to default');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF077D38),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _saveSettings() {
    _showSuccessSnackbar('Settings saved successfully');
  }

  void _showDataDownloadDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Download Your Data'),
        content: const Text(
          'We will prepare a copy of all your data including profile, CVs, applications, and activity history. This may take a few minutes.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessSnackbar('Download started. You will receive an email with your data.');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF077D38),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Download'),
          ),
        ],
      ),
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Clear Cache'),
        content: const Text(
          'This will clear temporary files and free up storage space. Your data and settings will not be affected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessSnackbar('Cache cleared successfully');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Clear Cache'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 28,
            ),
            const SizedBox(width: 8),
            const Text('Delete Account'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This action is permanent and cannot be undone.',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Deleting your account will permanently remove:\n'
                    '• All your CVs and documents\n'
                    '• Job applications and history\n'
                    '• Profile information\n'
                    '• All saved data',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showConfirmDeletionDialog();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _showConfirmDeletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Confirm Deletion'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Are you absolutely sure you want to delete your account?',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12),
            Text(
              'Type "DELETE" to confirm',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 12),
            TextField(
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: 'Type DELETE here',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessSnackbar('Account deletion requested. You will receive an email confirmation.');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Confirm Delete'),
          ),
        ],
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF077D38),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}