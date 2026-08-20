import 'package:flutter/material.dart';

/// Terms of Service Screen for GulfWant
class TermsOfServiceScreen extends StatefulWidget {
  const TermsOfServiceScreen({super.key});

  @override
  State<TermsOfServiceScreen> createState() => _TermsOfServiceScreenState();
}

class _TermsOfServiceScreenState extends State<TermsOfServiceScreen> {
  final DateTime _lastUpdated = DateTime(2026, 7, 27);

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
          'Terms of Service',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showShareDialog();
            },
            icon: const Icon(Icons.share_outlined, color: Colors.white),
            tooltip: 'Share',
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
              padding: const EdgeInsets.all(20),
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
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.gavel,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Terms of Service',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Last Updated: ${_formatDate(_lastUpdated)}',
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

            // Quick Navigation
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
                  const Text(
                    'Quick Navigation',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildQuickNavChip('Introduction', 0),
                      _buildQuickNavChip('User Account', 1),
                      _buildQuickNavChip('Services', 2),
                      _buildQuickNavChip('User Obligations', 3),
                      _buildQuickNavChip('Intellectual Property', 4),
                      _buildQuickNavChip('Privacy', 5),
                      _buildQuickNavChip('Disclaimer', 6),
                      _buildQuickNavChip('Termination', 7),
                      _buildQuickNavChip('Governing Law', 8),
                      _buildQuickNavChip('Contact', 9),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Terms Content
            Container(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection(
                    id: 'introduction',
                    number: '1',
                    title: 'Introduction',
                    content: '''
Welcome to GulfWant. By using our application, you agree to these Terms of Service. Please read them carefully.

These terms govern your use of GulfWant's services, including CV building, visa checking, job applications, and all related features provided through our mobile application and website.

If you do not agree with any part of these terms, you must not use our services. We reserve the right to update these terms at any time, and continued use constitutes acceptance of the updated terms.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'account',
                    number: '2',
                    title: 'User Account',
                    content: '''
2.1 You must create an account to access our services. You are responsible for maintaining the confidentiality of your account credentials.

2.2 You must provide accurate and complete information during registration. You are responsible for all activities that occur under your account.

2.3 You must be at least 18 years old to use our services. If you are under 18, you must have parental consent.

2.4 You are responsible for keeping your account information up to date and secure. Notify us immediately of any unauthorized access.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'services',
                    number: '3',
                    title: 'Our Services',
                    content: '''
3.1 GulfWant provides CV creation, visa checking, job application, and community features.

3.2 We strive to provide accurate information but do not guarantee the completeness or reliability of any content on our platform.

3.3 Our services are provided "as is" and "as available" without warranties of any kind.

3.4 We reserve the right to modify, suspend, or discontinue any service at any time without prior notice.

3.5 Some services may require payment. All fees are clearly displayed before purchase.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'obligations',
                    number: '4',
                    title: 'User Obligations',
                    content: '''
4.1 You agree to use our services lawfully and not for any illegal or unauthorized purpose.

4.2 You will not upload, post, or share content that is unlawful, harmful, threatening, abusive, or discriminatory.

4.3 You will not attempt to hack, disrupt, or interfere with our services or servers.

4.4 You will not impersonate others or provide false information on our platform.

4.5 You will respect the privacy and rights of other users.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'intellectual',
                    number: '5',
                    title: 'Intellectual Property',
                    content: '''
5.1 All content on GulfWant, including templates, logos, and designs, are protected by copyright and intellectual property laws.

5.2 You retain ownership of the CVs and content you create on our platform.

5.3 You grant us a license to use your content to provide our services, including displaying and storing it.

5.4 You may not reproduce, distribute, or modify any of our protected content without permission.

5.5 All trademarks, service marks, and trade names are the property of their respective owners.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'privacy',
                    number: '6',
                    title: 'Privacy Policy',
                    content: '''
6.1 Your privacy is important to us. Our Privacy Policy explains how we collect, use, and protect your personal information.

6.2 We collect personal information to provide and improve our services, including profile data, CV content, and application history.

6.3 We do not sell your personal information to third parties.

6.4 We use industry-standard security measures to protect your data.

6.5 You can request to delete your account and data at any time.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'disclaimer',
                    number: '7',
                    title: 'Disclaimer of Warranties',
                    content: '''
7.1 Our services are provided on an "as is" and "as available" basis.

7.2 We do not warrant that our services will be uninterrupted, secure, or error-free.

7.3 We are not responsible for the accuracy of third-party information or content on our platform.

7.4 We do not guarantee job placements or visa approvals through our services.

7.5 Your use of our services is at your own risk.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'termination',
                    number: '8',
                    title: 'Termination',
                    content: '''
8.1 We reserve the right to suspend or terminate your account for violation of these terms.

8.2 You may terminate your account at any time by contacting our support team.

8.3 Upon termination, we may delete your account and associated data.

8.4 Certain provisions will survive termination, including intellectual property, disclaimer, and liability provisions.

8.5 We reserve the right to discontinue our services without prior notice.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'governing',
                    number: '9',
                    title: 'Governing Law',
                    content: '''
9.1 These terms are governed by the laws of the United Arab Emirates.

9.2 Any disputes arising from these terms will be subject to the exclusive jurisdiction of the courts of Dubai, UAE.

9.3 Our failure to enforce any provision does not waive our right to enforce it later.

9.4 If any provision is found to be invalid, the remaining provisions will remain in full effect.

9.5 These terms constitute the entire agreement between you and GulfWant.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'contact',
                    number: '10',
                    title: 'Contact Information',
                    content: '''
If you have any questions about these Terms of Service, please contact us:

📧 Email: support@gulfwant.com
📱 Phone: +971 50 123 4567
🌐 Website: https://gulfwant.com
📍 Address: Dubai, United Arab Emirates

We aim to respond to all inquiries within 24-48 hours.
''',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Acceptance Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.green[100]!,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: Colors.green[700],
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Acceptance of Terms',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        Text(
                          'By using GulfWant, you agree to these terms. Last updated ${_formatDate(_lastUpdated)}.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.green[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Print/Download Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {
                  _showOptionsDialog();
                },
                icon: const Icon(Icons.download_outlined),
                label: const Text(
                  'Download Terms (PDF)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF077D38),
                  side: const BorderSide(
                    color: Color(0xFF077D38),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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

  Widget _buildQuickNavChip(String label, int index) {
    return GestureDetector(
      onTap: () {
        _scrollToSection(index);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF077D38).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF077D38).withValues(alpha: 0.2),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF077D38),
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String id,
    required String number,
    required String title,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFF077D38).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF077D38),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.only(left: 40),
          child: Text(
            content.trim(),
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.8,
            ),
          ),
        ),
      ],
    );
  }

  void _scrollToSection(int index) {
    // Implement scroll to section
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigating to section ${index + 1}'),
        backgroundColor: const Color(0xFF077D38),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _showOptionsDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Download Options',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _buildOptionTile(
                icon: Icons.picture_as_pdf,
                color: Colors.red,
                title: 'Download as PDF',
                subtitle: 'Save terms as PDF file',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('PDF download started');
                },
              ),
              _buildOptionTile(
                icon: Icons.print,
                color: Colors.blue,
                title: 'Print Terms',
                subtitle: 'Print the terms of service',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('Print started');
                },
              ),
              _buildOptionTile(
                icon: Icons.copy_outlined,
                color: Colors.purple,
                title: 'Copy to Clipboard',
                subtitle: 'Copy all terms to clipboard',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('Copied to clipboard');
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: Colors.grey[600],
        ),
      ),
      onTap: onTap,
    );
  }

  void _showShareDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Share Terms',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _buildOptionTile(
                icon: Icons.link,
                color: Colors.blue,
                title: 'Copy Link',
                subtitle: 'Share link to terms',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('Link copied');
                },
              ),
              _buildOptionTile(
                icon: Icons.email_outlined,
                color: Colors.red,
                title: 'Email Terms',
                subtitle: 'Send via email',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('Email opened');
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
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