import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';


class VisaCheckScreen extends StatefulWidget {
  const VisaCheckScreen({super.key});

  @override
  State<VisaCheckScreen> createState() => _VisaCheckScreenState();
}

class _VisaCheckScreenState extends State<VisaCheckScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passportController = TextEditingController();
  final _nationalityController = TextEditingController();
  String? _selectedVisaType;
  String? _selectedCountry;
  bool _isLoading = false;
  bool _showWebView = false;
  String? _visaPortalUrl;
  String? _visaStatus;
  String? _eligibilityMessage;
  late final WebViewController _webViewController;

  final List<String> _visaTypes = [
    'Work Visa',
    'Tourist Visa',
    'Student Visa',
    'Business Visa',
    'Family Visa',
    'Transit Visa',
  ];


  final List<Map<String, String>> _countriesWithPortals = [
    {'name': 'United Arab Emirates', 'url': 'https://smartservices.icp.gov.ae/echannels/web/client/guest/index.html#/serviceCatalog'},
    {'name': 'Saudi Arabia', 'url': 'https://visa.mofa.gov.sa/visaservices/searchvisa'},
    {'name': 'Qatar', 'url': 'https://portal.moi.gov.qa/qatarvisas/visa-check'},
    {'name': 'Kuwait', 'url': 'https://e.gov.kw/sites/kgoenglish/Pages/ResidentsAndVisitors/Residents/ResidencyVisaValidity.aspx'},
    {'name': 'Oman', 'url': 'https://evisa.rop.gov.om/en/check-visa-status'},
    {'name': 'Bahrain', 'url': 'https://www.evisa.gov.bh/CheckVisaStatus'},
    {'name': 'United States', 'url': 'https://ceac.state.gov/CEACStatTracker/Status.aspx'},
    {'name': 'United Kingdom', 'url': 'https://www.gov.uk/check-uk-visa'},
    {'name': 'Canada', 'url': 'https://www.canada.ca/en/immigration-refugees-citizenship/services/application/check-status.html'},
    {'name': 'Australia', 'url': 'https://immi.homeaffairs.gov.au/visas/already-have-a-visa/check-visa-details-and-conditions'},
    {'name': 'Germany', 'url': 'https://www.auswaertiges-amt.de/en/visa-service'},
    {'name': 'France', 'url': 'https://france-visas.gouv.fr/en/web/france-visas/visa-status'},
    {'name': 'India', 'url': 'https://indianvisaonline.gov.in/visa/statusEnquiry'},
    {'name': 'Pakistan', 'url': 'https://visa.nadra.gov.pk/visa-status/'},
    {'name': 'Philippines', 'url': 'https://www.dfa.gov.ph/visa'},
    {'name': 'Egypt', 'url': 'https://www.visa2egypt.gov.eg/visa-status'},
    {'name': 'Lebanon', 'url': 'https://evisa.mfa.gov.lb/check_status'},
    {'name': 'Jordan', 'url': 'https://eservices.moi.gov.jo/visa/visa_status.jsp'},
  ];

  // Safe platform check that works on web
  bool get _isWebPlatform {
    // Web platform detection - works on all platforms
    return identical(0, 0.0);
  }

  // Check if running on mobile
  bool get _isMobilePlatform {
    if (_isWebPlatform) return false;
    try {
      return Platform.isAndroid || Platform.isIOS;
    } catch (e) {
      return false;
    }
  }

  @override
  void initState() {
    super.initState();

    // Only initialize WebViewController for mobile platforms
    if (!_isWebPlatform && _isMobilePlatform) {
      _webViewController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000))
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {},
            onPageStarted: (String url) {},
            onPageFinished: (String url) {},
            onWebResourceError: (WebResourceError error) {},
          ),
        );
    }
  }

  @override
  void dispose() {
    _passportController.dispose();
    _nationalityController.dispose();
    super.dispose();
  }

  String _getPortalUrl(String countryName) {
    final portal = _countriesWithPortals.firstWhere(
          (item) => item['name'] == countryName,
      orElse: () => {'url': ''},
    );
    return portal['url'] ?? '';
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    try {
      if (!await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      )) {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      // Fallback - try with platform default
      await launchUrl(uri);
    }
  }

  void _checkVisa() async {
    if (!_formKey.currentState!.validate()) return;

    final portalUrl = _getPortalUrl(_selectedCountry!);

    if (portalUrl.isEmpty) {
      setState(() {
        _visaStatus = 'Portal Not Available';
        _eligibilityMessage = 'Please visit the official embassy website for visa verification.';
        _showWebView = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _visaStatus = null;
      _eligibilityMessage = null;
      _showWebView = false;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isLoading = false;
      _visaPortalUrl = portalUrl;

      // For web platform, open in new tab
      if (_isWebPlatform) {
        _launchUrl(portalUrl);
        _showWebView = false;
        _visaStatus = 'Opening in Browser';
        _eligibilityMessage = 'The official visa portal is opening in a new tab.';
      } else if (_isMobilePlatform) {
        // For mobile, show WebView
        _showWebView = true;
        _webViewController.loadRequest(Uri.parse(portalUrl));
      } else {
        // Fallback for any other platform
        _launchUrl(portalUrl);
        _showWebView = false;
        _visaStatus = 'Opening in Browser';
        _eligibilityMessage = 'The official visa portal is opening in your browser.';
      }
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
          'Visa Check',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _passportController.clear();
              _nationalityController.clear();
              setState(() {
                _selectedVisaType = null;
                _selectedCountry = null;
                _visaStatus = null;
                _eligibilityMessage = null;
                _showWebView = false;
                _visaPortalUrl = null;
              });
            },
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Reset',
          ),
        ],
      ),
      body: _showWebView && _isMobilePlatform
          ? Column(
        children: [
          // Back button to return to form
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _showWebView = false;
                      _visaPortalUrl = null;
                    });
                  },
                  icon: const Icon(Icons.arrow_back, color: Color(0xFF077D38)),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Visa Check Portal',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1A1A1A),
                        ),
                      ),
                      Text(
                        '$_selectedCountry Official Portal',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    _webViewController.reload();
                  },
                  icon: const Icon(Icons.refresh, color: Color(0xFF077D38)),
                ),
              ],
            ),
          ),
          // WebView
          Expanded(
            child: WebViewWidget(controller: _webViewController),
          ),
        ],
      )
          : SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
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
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF077D38).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.verified_user,
                      color: Color(0xFF077D38),
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Visa Status Check',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Check your visa status on official government portals',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Info Card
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
                          _isWebPlatform ? 'How it works (Web)' : 'How it works',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _isWebPlatform
                              ? 'Select your destination country and click "Check Visa Status" to open the official government portal in a new tab for visa verification.'
                              : 'Select your destination country and click "Check Visa Status" to access the official government portal directly in the app.',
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

            // Form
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Passport Number
                    TextFormField(
                      controller: _passportController,
                      decoration: const InputDecoration(
                        labelText: 'Passport Number',
                        hintText: 'Enter your passport number',
                        prefixIcon: Icon(Icons.book),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your passport number';
                        }
                        if (value.length < 6) {
                          return 'Passport number must be at least 6 characters';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Nationality
                    TextFormField(
                      controller: _nationalityController,
                      decoration: const InputDecoration(
                        labelText: 'Nationality',
                        hintText: 'Enter your nationality',
                        prefixIcon: Icon(Icons.flag),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your nationality';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Country
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCountry,
                      decoration: const InputDecoration(
                        labelText: 'Destination Country',
                        prefixIcon: Icon(Icons.location_on),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      items: _countriesWithPortals.map((country) {
                        return DropdownMenuItem(
                          value: country['name'],
                          child: Text(country['name']!),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCountry = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select a destination country';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Visa Type
                    DropdownButtonFormField<String>(
                      initialValue: _selectedVisaType,
                      decoration: const InputDecoration(
                        labelText: 'Visa Type',
                        prefixIcon: Icon(Icons.assignment),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      items: _visaTypes.map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedVisaType = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select a visa type';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    // Check Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _checkVisa,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF077D38),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _isWebPlatform
                                  ? Icons.open_in_browser
                                  : Icons.open_in_browser,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _isWebPlatform
                                  ? 'Open Portal in Browser'
                                  : 'Check Visa Status',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Results
            if (_visaStatus != null && !_showWebView) ...[
              const SizedBox(height: 20),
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
                  border: Border.all(
                    color: _visaStatus == 'Portal Not Available'
                        ? Colors.orange
                        : Colors.green,
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _visaStatus == 'Portal Not Available'
                                ? Colors.orange.withValues(alpha: 0.1)
                                : Colors.green.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _visaStatus == 'Portal Not Available'
                                ? Icons.warning
                                : Icons.check_circle,
                            color: _visaStatus == 'Portal Not Available'
                                ? Colors.orange
                                : Colors.green,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Visa Status: $_visaStatus',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: _visaStatus == 'Portal Not Available'
                                      ? Colors.orange
                                      : Colors.green,
                                ),
                              ),
                              Text(
                                _eligibilityMessage ?? '',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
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
            ],

            // Quick Tips
            const SizedBox(height: 20),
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
                          'Quick Tips',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '• Official portals require passport and visa details\n'
                              '• Keep your visa number ready for verification\n'
                              '• Some portals may require additional documents\n'
                              '• Always verify on official government websites',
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
          ],
        ),
      ),
    );
  }
}