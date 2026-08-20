import 'package:flutter/material.dart';

/// FAQ Screen for GulfWant
class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  String _searchQuery = '';
  List<FAQItem> _filteredFaqs = [];
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Account',
    'CV Builder',
    'Visa Check',
    'Jobs',
    'Payments',
    'Technical',
  ];

  final List<FAQItem> _allFaqs = [
    // Account Related
    FAQItem(
      id: '1',
      question: 'How do I create an account?',
      answer: 'To create an account, tap on the "Sign Up" button on the login screen. Fill in your personal details including name, email, phone number, and create a password. You will receive a verification email to activate your account.',
      category: 'Account',
      icon: Icons.person_add_outlined,
      isPopular: true,
    ),
    FAQItem(
      id: '2',
      question: 'How do I reset my password?',
      answer: 'Go to the login screen and tap on "Forgot Password". Enter your registered email address and you will receive an OTP. Enter the OTP and set a new password. Make sure your new password is at least 6 characters long.',
      category: 'Account',
      icon: Icons.lock_reset_outlined,
      isPopular: true,
    ),
    FAQItem(
      id: '3',
      question: 'How do I update my profile information?',
      answer: 'Tap on your profile icon in the top right corner of the home screen. From there, you can edit your personal information, update your photo, change your phone number, and update your address details.',
      category: 'Account',
      icon: Icons.person_outline,
      isPopular: false,
    ),
    FAQItem(
      id: '4',
      question: 'How do I change my email address?',
      answer: 'Go to Settings > Account > Email. Enter your new email address and confirm your password. You will receive a verification email at the new address. Click the verification link to confirm the change.',
      category: 'Account',
      icon: Icons.email_outlined,
      isPopular: false,
    ),

    // CV Builder Related
    FAQItem(
      id: '5',
      question: 'How do I create a CV?',
      answer: 'To create a CV, go to the "CV Builder" section from the home screen. Click on "Create New CV" and choose a template. Fill in your personal details, education, work experience, skills, and other sections. You can preview and download your CV anytime.',
      category: 'CV Builder',
      icon: Icons.description_outlined,
      isPopular: true,
    ),
    FAQItem(
      id: '6',
      question: 'Can I customize my CV template?',
      answer: 'Yes! You can customize colors, fonts, and layout. You can also add or remove sections, reorder sections, and upload your own images. The CV builder provides multiple professional templates to choose from.',
      category: 'CV Builder',
      icon: Icons.edit_outlined,
      isPopular: false,
    ),
    FAQItem(
      id: '7',
      question: 'How do I download my CV as PDF?',
      answer: 'After creating your CV, tap on the "Download" button. Select "PDF" format from the options. Your CV will be generated as a professional PDF document ready for sharing or printing.',
      category: 'CV Builder',
      icon: Icons.download_outlined,
      isPopular: true,
    ),
    FAQItem(
      id: '8',
      question: 'What is ATS optimization?',
      answer: 'ATS (Applicant Tracking System) optimization helps your CV get past automated screening systems. It ensures your CV uses the right keywords and formatting that ATS software can read easily, increasing your chances of getting shortlisted.',
      category: 'CV Builder',
      icon: Icons.auto_fix_high,
      isPopular: false,
    ),

    // Visa Check Related
    FAQItem(
      id: '9',
      question: 'How do I check my visa status?',
      answer: 'Go to the "Visa Check" section, select your destination country, and enter your passport number and other required details. You will be redirected to the official government portal for real-time visa verification.',
      category: 'Visa Check',
      icon: Icons.gavel_outlined,
      isPopular: true,
    ),
    FAQItem(
      id: '10',
      question: 'Is the visa check feature free?',
      answer: 'Basic visa status checks are free. For detailed reports, real-time updates, and multi-country verification, we offer a Premium plan with additional features.',
      category: 'Visa Check',
      icon: Icons.verified_outlined,
      isPopular: false,
    ),
    FAQItem(
      id: '11',
      question: 'Which countries are supported for visa check?',
      answer: 'We support visa checking for UAE, Saudi Arabia, Qatar, Kuwait, Oman, Bahrain, United States, United Kingdom, Canada, Australia, Germany, France, India, Pakistan, Philippines, Egypt, Lebanon, and Jordan.',
      category: 'Visa Check',
      icon: Icons.public_outlined,
      isPopular: false,
    ),

    // Jobs Related
    FAQItem(
      id: '12',
      question: 'How do I apply for jobs?',
      answer: 'Browse job listings on the home page or in the "Jobs" section. Click on any job that interests you to view details. Tap "Apply Now" and submit your application. You can track all applications in "My Applications".',
      category: 'Jobs',
      icon: Icons.work_outline,
      isPopular: true,
    ),
    FAQItem(
      id: '13',
      question: 'How do I track my job applications?',
      answer: 'Go to "My Applications" section from the home screen. You can see all your applications with their current status - Submitted, In Review, Shortlisted, Interview Scheduled, Offered, or Rejected.',
      category: 'Jobs',
      icon: Icons.track_changes_outlined,
      isPopular: false,
    ),
    FAQItem(
      id: '14',
      question: 'How do I save jobs for later?',
      answer: 'While viewing a job, tap on the bookmark icon to save it. You can access all saved jobs from the "Saved Jobs" section in your profile.',
      category: 'Jobs',
      icon: Icons.bookmark_outline,
      isPopular: false,
    ),

    // Payments Related
    FAQItem(
      id: '15',
      question: 'What payment methods do you accept?',
      answer: 'We accept all major credit/debit cards (Visa, MasterCard, American Express), Apple Pay, Google Pay, and bank transfers. All payments are processed securely through our payment gateway.',
      category: 'Payments',
      icon: Icons.payment_outlined,
      isPopular: false,
    ),
    FAQItem(
      id: '16',
      question: 'How do I cancel my subscription?',
      answer: 'Go to Settings > Subscriptions. Tap on your active subscription and select "Cancel Subscription". You will continue to have access until the end of your current billing period.',
      category: 'Payments',
      icon: Icons.cancel_outlined,
      isPopular: false,
    ),
    FAQItem(
      id: '17',
      question: 'Is my payment information secure?',
      answer: 'Yes! We use industry-standard encryption and secure payment gateways. Your payment details are never stored on our servers. We are PCI-DSS compliant.',
      category: 'Payments',
      icon: Icons.security_outlined,
      isPopular: false,
    ),

    // Technical Related
    FAQItem(
      id: '18',
      question: 'The app is not loading properly. What should I do?',
      answer: 'Try these steps: 1. Close and reopen the app. 2. Check your internet connection. 3. Clear app cache from Settings. 4. Update to the latest version. 5. Restart your device. If the issue persists, contact our support team.',
      category: 'Technical',
      icon: Icons.error_outline,
      isPopular: false,
    ),
    FAQItem(
      id: '19',
      question: 'How do I update the app?',
      answer: 'For Android: Go to Play Store > My Apps & Games > Update GulfWant. For iOS: Go to App Store > Updates > Update GulfWant. You can also enable auto-updates in your device settings.',
      category: 'Technical',
      icon: Icons.system_update_outlined,
      isPopular: false,
    ),
    FAQItem(
      id: '20',
      question: 'How to report a bug or issue?',
      answer: 'Go to Settings > Help & Support > Report a Problem. Describe the issue in detail and attach screenshots if possible. Our technical team will investigate and resolve the issue promptly.',
      category: 'Technical',
      icon: Icons.bug_report_outlined,
      isPopular: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredFaqs = _allFaqs;
  }

  void _filterFaqs() {
    setState(() {
      _filteredFaqs = _allFaqs.where((faq) {
        final matchesCategory = _selectedCategory == 'All' || faq.category == _selectedCategory;
        final matchesSearch = faq.question.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            faq.answer.toLowerCase().contains(_searchQuery.toLowerCase());
        return matchesCategory && matchesSearch;
      }).toList();
    });
  }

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
          'FAQ',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _searchQuery = '';
                _selectedCategory = 'All';
                _filterFaqs();
              });
            },
            icon: const Icon(Icons.clear_all, color: Colors.white),
            tooltip: 'Reset Filters',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              onChanged: (value) {
                _searchQuery = value;
                _filterFaqs();
              },
              decoration: InputDecoration(
                hintText: 'Search FAQs...',
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 14,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFF666666),
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () {
                    setState(() {
                      _searchQuery = '';
                      _filterFaqs();
                    });
                  },
                )
                    : null,
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Category Filter
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = _selectedCategory == category;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                        _filterFaqs();
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF077D38)
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF077D38)
                              : Colors.grey[300]!,
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : Colors.grey[700],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Results Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredFaqs.length} FAQs found',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                if (_filteredFaqs.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _searchQuery = '';
                        _selectedCategory = 'All';
                        _filterFaqs();
                      });
                    },
                    child: Text(
                      'Reset All',
                      style: TextStyle(
                        fontSize: 13,
                        color: const Color(0xFF077D38),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // FAQ List
          Expanded(
            child: _filteredFaqs.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredFaqs.length,
              itemBuilder: (context, index) {
                final faq = _filteredFaqs[index];
                return _buildFAQItem(faq, isSmallScreen);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_outlined,
            size: 64,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'No FAQs found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _searchQuery = '';
                _selectedCategory = 'All';
                _filterFaqs();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF077D38),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Reset Filters'),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem(FAQItem faq, bool isSmallScreen) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF077D38).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              faq.icon,
              color: const Color(0xFF077D38),
              size: 22,
            ),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  faq.question,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : 15,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
              ),
              if (faq.isPopular) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.orange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Text(
                    'Popular',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          trailing: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF666666),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      faq.answer,
                      style: TextStyle(
                        fontSize: isSmallScreen ? 13 : 14,
                        color: Colors.grey[700],
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // Copy answer to clipboard
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Answer copied to clipboard'),
                                backgroundColor: Color(0xFF077D38),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF077D38).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.copy_outlined,
                                  size: 14,
                                  color: const Color(0xFF077D38),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Copy Answer',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color(0xFF077D38),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF077D38).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.thumb_up_outlined,
                                size: 14,
                                color: const Color(0xFF077D38),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Was this helpful?',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: const Color(0xFF077D38),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FAQItem {
  final String id;
  final String question;
  final String answer;
  final String category;
  final IconData icon;
  final bool isPopular;

  FAQItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    required this.icon,
    required this.isPopular,
  });
}