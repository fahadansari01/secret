import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utility/color_list.dart';
import '../../home_screen.dart';

class LiveOnlineInterviewScreen extends StatefulWidget {
  const LiveOnlineInterviewScreen({super.key});

  @override
  State<LiveOnlineInterviewScreen> createState() => _LiveOnlineInterviewScreenState();
}

class _LiveOnlineInterviewScreenState extends State<LiveOnlineInterviewScreen> {
  // Filter state
  String _selectedFilter = 'All';
  final List<String> _filterOptions = ['All', 'Live Now', 'Upcoming', 'Registered'];

  // Search controller
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Online Interviews list
  final List<OnlineInterview> allInterviews = [
    OnlineInterview(
      id: '1',
      companyName: 'Tech Gulf Solutions',
      companyLogo: 'T',
      position: 'Senior Flutter Developer',
      date: '15 Aug 2026',
      time: '10:00 AM - 11:30 AM',
      salary: 'AED 15,000 - 20,000',
      location: 'Dubai, UAE (Remote)',
      benefits: ['Health Insurance', 'Annual Bonus', 'Flexible Hours', 'Remote Work'],
      totalApplicants: 34,
      isLive: true,
      meetingLink: 'https://zoom.us/join/123456',
      description: 'Looking for experienced Flutter developers with 3+ years experience in mobile app development.',
    ),
    OnlineInterview(
      id: '2',
      companyName: 'Saudi Aramco',
      companyLogo: 'S',
      position: 'Mechanical Engineer',
      date: '16 Aug 2026',
      time: '2:00 PM - 3:30 PM',
      salary: 'SAR 12,000 - 18,000',
      location: 'Riyadh, KSA (Remote)',
      benefits: ['Accommodation', 'Transport', 'Medical Insurance', 'Annual Leave'],
      totalApplicants: 56,
      isLive: false,
      meetingLink: 'https://zoom.us/join/789012',
      description: 'Urgently hiring Mechanical Engineers for oil & gas projects in Saudi Arabia.',
    ),
    OnlineInterview(
      id: '3',
      companyName: 'Emirates Group',
      companyLogo: 'E',
      position: 'Aviation Manager',
      date: '18 Aug 2026',
      time: '11:00 AM - 12:30 PM',
      salary: 'AED 25,000 - 35,000',
      location: 'Dubai, UAE (Remote)',
      benefits: ['Housing Allowance', 'Education Allowance', 'Annual Bonus', 'Health Insurance'],
      totalApplicants: 28,
      isLive: false,
      meetingLink: 'https://zoom.us/join/345678',
      description: 'Seeking experienced Aviation Managers with 5+ years experience in airport operations.',
    ),
    OnlineInterview(
      id: '4',
      companyName: 'Qatar Energy',
      companyLogo: 'Q',
      position: 'Project Manager',
      date: '20 Aug 2026',
      time: '3:00 PM - 4:30 PM',
      salary: 'QAR 18,000 - 25,000',
      location: 'Doha, Qatar (Remote)',
      benefits: ['Family Visa', 'Schooling', 'Medical', 'Annual Bonus'],
      totalApplicants: 41,
      isLive: false,
      meetingLink: 'https://zoom.us/join/901234',
      description: 'Project Manager needed for major energy projects in Qatar. Experience in energy sector required.',
    ),
    OnlineInterview(
      id: '5',
      companyName: 'Gulf Bank',
      companyLogo: 'G',
      position: 'Banking Manager',
      date: '22 Aug 2026',
      time: '9:00 AM - 10:30 AM',
      salary: 'KWD 2,500 - 3,500',
      location: 'Kuwait City, Kuwait (Remote)',
      benefits: ['Housing Allowance', 'Annual Bonus', 'Health Insurance', 'Car Allowance'],
      totalApplicants: 23,
      isLive: false,
      meetingLink: 'https://zoom.us/join/567890',
      description: 'Experienced Banking Manager needed for leading bank in Kuwait.',
    ),
    OnlineInterview(
      id: '6',
      companyName: 'Almarai',
      companyLogo: 'A',
      position: 'Supply Chain Manager',
      date: '25 Aug 2026',
      time: '1:00 PM - 2:30 PM',
      salary: 'SAR 15,000 - 22,000',
      location: 'Riyadh, KSA (Remote)',
      benefits: ['Medical Insurance', 'Annual Bonus', 'Transport', 'Education Allowance'],
      totalApplicants: 19,
      isLive: false,
      meetingLink: 'https://zoom.us/join/678901',
      description: 'Leading FMCG company looking for Supply Chain Manager.',
    ),
    OnlineInterview(
      id: '7',
      companyName: 'Emaar Properties',
      companyLogo: 'E',
      position: 'Real Estate Manager',
      date: '28 Aug 2026',
      time: '11:00 AM - 12:30 PM',
      salary: 'AED 20,000 - 30,000',
      location: 'Dubai, UAE (Remote)',
      benefits: ['Housing Allowance', 'Annual Bonus', 'Health Insurance', 'Flexible Hours'],
      totalApplicants: 31,
      isLive: true,
      meetingLink: 'https://zoom.us/join/789012',
      description: 'Real Estate Manager needed for Dubai\'s leading property developer.',
    ),
  ];

  // Get filtered interviews
  List<OnlineInterview> get _filteredInterviews {
    var interviews = allInterviews;

    switch (_selectedFilter) {
      case 'Live Now':
        interviews = interviews.where((i) => i.isLive).toList();
        break;
      case 'Upcoming':
        interviews = interviews.where((i) => !i.isLive).toList();
        break;
      case 'Registered':
        interviews = interviews.where((i) => i.totalApplicants > 30).toList();
        break;
      default:
        break;
    }

    if (_searchQuery.isNotEmpty) {
      interviews = interviews.where((i) =>
      i.companyName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          i.position.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          i.location.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    return interviews;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth >= 900;
    final isTablet = screenWidth >= 600 && screenWidth < 900;
    final isMobile = screenWidth < 600;

    final filteredInterviews = _filteredInterviews;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(isMobile, isWeb),
      body: Column(
        children: [
          _buildSearchBar(isMobile, isWeb),
          _buildFilterChips(isMobile, isWeb),
          const SizedBox(height: 8),
          _buildStatsBar(filteredInterviews.length, isMobile),
          const SizedBox(height: 8),
          Expanded(
            child: filteredInterviews.isEmpty
                ? _buildEmptyState()
                : _buildInterviewList(filteredInterviews, isWeb, isTablet, isMobile),
          ),
        ],
      ),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(bool isMobile, bool isWeb) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black87),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Live Online Interviews',
        style: TextStyle(
          color: Colors.black87,
          fontSize: isMobile ? 18 : 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh, color: Colors.black87),
          onPressed: () {
            setState(() {});
          },
        ),
      ],
    );
  }

  // ==================== SEARCH BAR ====================
  Widget _buildSearchBar(bool isMobile, bool isWeb) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 40 : (isMobile ? 16 : 24),
        vertical: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: isWeb ? 'Search interviews by company, position, or location...' : 'Search interviews...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: isWeb ? 14 : 13),
                prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                  icon: Icon(Icons.clear, color: Colors.grey[400]),
                  onPressed: () {
                    setState(() {
                      _searchQuery = '';
                      _searchController.clear();
                    });
                  },
                )
                    : null,
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Appcolors.primary, width: 2),
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: isWeb ? 16 : 12,
                  horizontal: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== FILTER CHIPS ====================
  Widget _buildFilterChips(bool isMobile, bool isWeb) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 40 : (isMobile ? 16 : 24),
      ),
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filterOptions.length,
        itemBuilder: (context, index) {
          final filter = _filterOptions[index];
          final isSelected = _selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              selected: isSelected,
              label: Text(filter),
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              backgroundColor: Colors.grey[100],
              selectedColor: Appcolors.primary.withValues(alpha: 0.1),
              labelStyle: TextStyle(
                color: isSelected ? Appcolors.primary : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                fontSize: isWeb ? 14 : (isMobile ? 12 : 13),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected ? Appcolors.primary : Colors.grey[300]!,
                  width: isSelected ? 2 : 1,
                ),
              ),
              showCheckmark: false,
              padding: EdgeInsets.symmetric(
                horizontal: isWeb ? 16 : 12,
                vertical: isWeb ? 10 : 8,
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== STATS BAR ====================
  Widget _buildStatsBar(int count, bool isMobile) {
    final liveCount = allInterviews.where((i) => i.isLive).length;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$_selectedFilter ($count)',
            style: TextStyle(
              fontSize: isMobile ? 13 : 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          if (liveCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$liveCount Live Now',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 13,
                      color: Colors.red[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ==================== INTERVIEW LIST ====================
  Widget _buildInterviewList(
      List<OnlineInterview> interviews,
      bool isWeb,
      bool isTablet,
      bool isMobile,
      ) {
    if (isWeb) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: GridView.builder(
          padding: const EdgeInsets.only(bottom: 20),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _getWebColumnCount(MediaQuery.of(context).size.width),
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.75,
          ),
          itemCount: interviews.length,
          itemBuilder: (context, index) {
            return _buildInterviewCard(interviews[index], isMobile, isWeb: true);
          },
        ),
      );
    } else if (isTablet) {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.7,
        ),
        itemCount: interviews.length,
        itemBuilder: (context, index) {
          return _buildInterviewCard(interviews[index], isMobile, isWeb: false);
        },
      );
    } else {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: interviews.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildInterviewCard(interviews[index], isMobile, isWeb: false),
          );
        },
      );
    }
  }

  int _getWebColumnCount(double width) {
    if (width >= 1400) return 4;
    if (width >= 1100) return 3;
    return 2;
  }

  // ==================== INTERVIEW CARD ====================
  Widget _buildInterviewCard(OnlineInterview interview, bool isMobile, {bool isWeb = false}) {
    return Container(
      padding: EdgeInsets.all(isWeb ? 20 : (isMobile ? 16 : 18)),
      decoration: BoxDecoration(
        color: interview.isLive
            ? Colors.green.withValues(alpha: 0.05)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: interview.isLive
              ? Colors.green.withValues(alpha: 0.3)
              : Colors.grey[200]!,
          width: interview.isLive ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                width: isWeb ? 60 : (isMobile ? 45 : 55),
                height: isWeb ? 60 : (isMobile ? 45 : 55),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Appcolors.primary, Appcolors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(isWeb ? 16 : (isMobile ? 12 : 14)),
                ),
                child: Center(
                  child: Text(
                    interview.companyLogo,
                    style: TextStyle(
                      fontSize: isWeb ? 24 : (isMobile ? 18 : 22),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      interview.position,
                      style: TextStyle(
                        fontSize: isWeb ? 18 : (isMobile ? 15 : 17),
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1A1A1A),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      interview.companyName,
                      style: TextStyle(
                        fontSize: isWeb ? 15 : (isMobile ? 12 : 14),
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (interview.isLive)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isWeb ? 14 : 12,
                    vertical: isWeb ? 6 : 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withValues(alpha: 0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Text(
                    'Live',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isWeb ? 14 : 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),

          // Details Grid
          Wrap(
            spacing: isWeb ? 12 : 8,
            runSpacing: isWeb ? 8 : 4,
            children: [
              _buildDetailChip(Icons.calendar_today, interview.date, isMobile, isWeb),
              _buildDetailChip(Icons.access_time, interview.time, isMobile, isWeb),
              _buildDetailChip(Icons.monetization_on, interview.salary, isMobile, isWeb),
              _buildDetailChip(Icons.location_on, interview.location, isMobile, isWeb),
            ],
          ),
          const SizedBox(height: 12),

          // Benefits
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: interview.benefits.map((benefit) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isWeb ? 12 : 10,
                  vertical: isWeb ? 6 : 4,
                ),
                decoration: BoxDecoration(
                  color: Appcolors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  benefit,
                  style: TextStyle(
                    fontSize: isWeb ? 12 : (isMobile ? 10 : 11),
                    color: Appcolors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          // Description
          Text(
            interview.description,
            maxLines: isWeb ? 3 : 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isWeb ? 14 : (isMobile ? 12 : 13),
              color: Colors.grey[600],
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),

          // Footer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: isWeb ? 18 : (isMobile ? 14 : 16),
                      color: Colors.grey[500],
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        '${interview.totalApplicants} applied',
                        style: TextStyle(
                          fontSize: isWeb ? 13 : (isMobile ? 11 : 12),
                          color: Colors.grey[500],
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(interview.totalApplicants * 0.3).round()} joined',
                        style: TextStyle(
                          fontSize: isWeb ? 12 : (isMobile ? 9 : 11),
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  _showJoinDialog(context, interview);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: interview.isLive ? Colors.green : Appcolors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: isWeb ? 20 : (isMobile ? 12 : 16),
                    vertical: isWeb ? 12 : (isMobile ? 6 : 8),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                  minimumSize: const Size(0, 0),
                ),
                icon: Icon(
                  interview.isLive ? Icons.play_arrow : Icons.event_available,
                  size: isWeb ? 18 : (isMobile ? 14 : 16),
                ),
                label: Text(
                  interview.isLive ? 'Join Now' : 'Register',
                  style: TextStyle(
                    fontSize: isWeb ? 14 : (isMobile ? 11 : 13),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== DETAIL CHIP ====================
  Widget _buildDetailChip(IconData icon, String text, bool isMobile, bool isWeb) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 10 : (isMobile ? 6 : 8),
        vertical: isWeb ? 6 : 4,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: isWeb ? 16 : (isMobile ? 12 : 14),
            color: Colors.grey[500],
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: isWeb ? 13 : (isMobile ? 10 : 12),
              color: Colors.grey[600],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ==================== EMPTY STATE ====================
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.video_call_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'No interviews found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters or search',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _selectedFilter = 'All';
                _searchQuery = '';
                _searchController.clear();
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Reset Filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== JOIN DIALOG ====================
  void _showJoinDialog(BuildContext context, OnlineInterview interview) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isWeb = MediaQuery.of(context).size.width >= 900;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        contentPadding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
        actionsPadding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
        title: Row(
          children: [
            Container(
              width: isMobile ? 35 : 40,
              height: isMobile ? 35 : 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Appcolors.primary, Appcolors.secondary],
                ),
                borderRadius: BorderRadius.circular(isMobile ? 8 : 10),
              ),
              child: Center(
                child: Text(
                  interview.companyLogo,
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                interview.position,
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                interview.companyName,
                style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 10),
              // Details
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _buildDialogDetail(Icons.calendar_today, interview.date),
                  _buildDialogDetail(Icons.access_time, interview.time),
                  _buildDialogDetail(Icons.monetization_on, interview.salary),
                  _buildDialogDetail(Icons.location_on, interview.location),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Benefits:',
                style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: interview.benefits.map((benefit) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Appcolors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      benefit,
                      style: TextStyle(
                        fontSize: isMobile ? 11 : 12,
                        color: Appcolors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              Text(
                'About this role:',
                style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                interview.description,
                style: TextStyle(
                  fontSize: isMobile ? 12 : 13,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.green.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Icon(Icons.people_outline, color: Colors.green[700], size: 16),
                    Text(
                      '${interview.totalApplicants} people applied',
                      style: TextStyle(
                        fontSize: isMobile ? 11 : 12,
                        color: Colors.green[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(interview.totalApplicants * 0.3).round()} joined',
                        style: TextStyle(
                          fontSize: isMobile ? 10 : 11,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Meeting Link
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.blue.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.link, color: Colors.blue[700], size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        interview.meetingLink,
                        style: TextStyle(
                          fontSize: isMobile ? 11 : 12,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✅ Registered for ${interview.position} at ${interview.companyName}'),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: interview.isLive ? Colors.green : Appcolors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: isWeb ? 24 : (isMobile ? 16 : 20),
                vertical: isWeb ? 14 : 10,
              ),
            ),
            child: Text(
              interview.isLive ? 'Join Now' : 'Register Now',
              style: TextStyle(
                fontSize: isWeb ? 16 : (isMobile ? 14 : 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogDetail(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.grey[500]),
          const SizedBox(width: 4),
          Text(
            text,
            style:  TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}