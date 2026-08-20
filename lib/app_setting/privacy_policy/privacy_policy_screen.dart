import 'package:flutter/material.dart';

/// Privacy Policy Screen for GulfWant
class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  final DateTime _lastUpdated = DateTime(2026, 7, 28);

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
          'Privacy Policy',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showDownloadOptions();
            },
            icon: const Icon(Icons.download_outlined, color: Colors.white),
            tooltip: 'Download Policy',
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
                      Icons.privacy_tip,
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
                          'Privacy Policy',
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
                      _buildQuickNavChip('Information We Collect', 1),
                      _buildQuickNavChip('How We Use Information', 2),
                      _buildQuickNavChip('Data Security', 3),
                      _buildQuickNavChip('Data Sharing', 4),
                      _buildQuickNavChip('Cookies', 5),
                      _buildQuickNavChip('Your Rights', 6),
                      _buildQuickNavChip('Data Retention', 7),
                      _buildQuickNavChip('Children Privacy', 8),
                      _buildQuickNavChip('Contact Us', 9),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Privacy Policy Content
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
Welcome to GulfWant. Your privacy is important to us. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application and services.

By using GulfWant, you agree to the collection and use of information in accordance with this policy. We are committed to protecting your personal information and being transparent about our practices.

This policy applies to all information collected through our app, website, and related services. Please read this policy carefully.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'collect',
                    number: '2',
                    title: 'Information We Collect',
                    content: '''
2.1 Personal Information You Provide:
- Full name and contact details (email, phone number)
- Professional information (job title, experience, education)
- CV content and documents you upload
- Profile photo and personal preferences
- Payment and billing information (when applicable)

2.2 Automatically Collected Information:
- Device information (model, OS version, unique device ID)
- Usage data (app features used, time spent, interactions)
- Location data (with your consent)
- IP address and browser type
- Log data and crash reports

2.3 Information from Third Parties:
- Social media profiles (if you connect your account)
- Job application status updates
- Visa verification responses
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'use',
                    number: '3',
                    title: 'How We Use Your Information',
                    content: '''
3.1 To Provide Services:
- Create and manage your account
- Build and manage your CVs
- Process visa checks and verifications
- Facilitate job applications
- Send notifications and updates

3.2 To Improve Services:
- Analyze usage patterns
- Personalize your experience
- Develop new features
- Fix bugs and technical issues

3.3 To Communicate:
- Send service-related notices
- Respond to your inquiries
- Share promotional offers (with your consent)
- Provide support and updates

3.4 For Legal Compliance:
- Comply with legal obligations
- Prevent fraud and misuse
- Protect our rights and interests
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'security',
                    number: '4',
                    title: 'Data Security',
                    content: '''
4.1 We implement industry-standard security measures to protect your personal information from unauthorized access, alteration, disclosure, or destruction.

4.2 We use:
- End-to-end encryption for data transmission
- Secure socket layer (SSL) technology
- Firewall protection
- Regular security audits

4.3 Your account is protected by a password. You are responsible for keeping your password secure and confidential.

4.4 We restrict access to your personal information to authorized personnel who need it to provide our services.

4.5 In the event of a data breach, we will notify you promptly in accordance with applicable laws.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'sharing',
                    number: '5',
                    title: 'Data Sharing',
                    content: '''
5.1 We do not sell your personal information to third parties.

5.2 We may share your information with:
- Service providers (hosting, payment processing, analytics)
- Government agencies (for visa verification)
- Employers (when you apply for jobs)
- Business partners (with your explicit consent)

5.3 We may disclose your information if required by law or to protect our rights.

5.4 We ensure all third parties maintain the same level of data protection as us.

5.5 We never share sensitive personal information without your explicit consent.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'cookies',
                    number: '6',
                    title: 'Cookies & Tracking Technologies',
                    content: '''
6.1 We use cookies and similar tracking technologies to enhance your experience and analyze usage.

6.2 Cookies help us:
- Remember your preferences
- Understand how you use our app
- Improve our services
- Provide personalized content

6.3 You can control cookie settings in your browser or device settings.

6.4 We use analytics tools to track app usage patterns and improve performance.

6.5 Third-party cookies may be used for marketing and analytics purposes.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'rights',
                    number: '7',
                    title: 'Your Rights',
                    content: '''
7.1 Right to Access: You can request a copy of your personal information.

7.2 Right to Rectification: You can correct inaccurate or incomplete information.

7.3 Right to Erasure: You can request deletion of your personal information.

7.4 Right to Restrict Processing: You can restrict how we use your data.

7.5 Right to Data Portability: You can receive your data in a portable format.

7.6 Right to Object: You can object to our processing of your data.

7.7 Right to Withdraw Consent: You can withdraw consent at any time.

7.8 To exercise these rights, please contact us at support@gulfwant.com.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'retention',
                    number: '8',
                    title: 'Data Retention',
                    content: '''
8.1 We retain your personal information for as long as your account is active.

8.2 After account deletion, we retain data for:
- Legal and regulatory requirements (up to 7 years)
- Dispute resolution
- Service improvement (anonymized data)

8.3 You can request early deletion of your data by contacting support.

8.4 We periodically review and delete inactive accounts and unnecessary data.

8.5 Data is securely disposed of when no longer needed.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'children',
                    number: '9',
                    title: 'Children\'s Privacy',
                    content: '''
9.1 Our services are not directed at children under the age of 18.

9.2 We do not knowingly collect personal information from children.

9.3 If you are under 18, you must have parental consent to use our services.

9.4 If we discover we have collected information from a child without consent, we will delete it promptly.

9.5 Parents or guardians can contact us to review or delete their child's information.
''',
                  ),

                  const Divider(height: 32),

                  _buildSection(
                    id: 'contact',
                    number: '10',
                    title: 'Contact Us',
                    content: '''
If you have any questions, concerns, or requests regarding this Privacy Policy, please contact us:

📧 Email: support@gulfwant.com
📱 Phone: +971 50 123 4567
🌐 Website: https://gulfwant.com
📍 Address: Dubai, United Arab Emirates

We aim to respond to all inquiries within 24-48 hours.

For data protection-related matters, you can reach our Data Protection Officer at dpo@gulfwant.com.
''',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.blue[100]!,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        color: Colors.blue[700],
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Your Privacy Matters',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We are committed to protecting your personal information and being transparent about our data practices. We will never sell your data to third parties.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue[700],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Consent Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.green[200]!,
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
                          'Accept Privacy Policy',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        Text(
                          'By using GulfWant, you agree to our Privacy Policy.',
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

            // Download Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showDownloadOptions();
                    },
                    icon: const Icon(Icons.download_outlined),
                    label: const Text(
                      'Download PDF',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF077D38),
                      side: const BorderSide(
                        color: Color(0xFF077D38),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showShareOptions();
                    },
                    icon: const Icon(Icons.share_outlined),
                    label: const Text(
                      'Share Policy',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF077D38),
                      side: const BorderSide(
                        color: Color(0xFF077D38),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigating to section ${index + 1}'),
        backgroundColor: const Color(0xFF077D38),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _showDownloadOptions() {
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
                subtitle: 'Save privacy policy as PDF file',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('PDF download started');
                },
              ),
              _buildOptionTile(
                icon: Icons.print,
                color: Colors.blue,
                title: 'Print Policy',
                subtitle: 'Print the privacy policy',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('Print started');
                },
              ),
              _buildOptionTile(
                icon: Icons.copy_outlined,
                color: Colors.purple,
                title: 'Copy to Clipboard',
                subtitle: 'Copy all policy to clipboard',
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

  void _showShareOptions() {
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
                'Share Privacy Policy',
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
                subtitle: 'Share link to privacy policy',
                onTap: () {
                  Navigator.pop(context);
                  _showSuccessSnackbar('Link copied');
                },
              ),
              _buildOptionTile(
                icon: Icons.email_outlined,
                color: Colors.red,
                title: 'Email Policy',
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