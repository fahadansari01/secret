import 'dart:async';
import 'package:flutter/material.dart';
import 'package:secret/home/parmotion_slider/parmotion_carousel.dart';
import 'package:secret/home/quick_action/build_quick_action.dart';
import 'package:secret/home/web_layout/web_layout.dart';

import '../community/community_social_screen.dart';
import '../notification/notification_screen.dart';
import '../profile_screen/my_aplication_job_applay/application_screen_jobaplay.dart';
import '../profile_screen/profile/profile_screen.dart';
import '../utility/app_fonts.dart';
import '../utility/color_list.dart';
import 'build_notification/build_notification.dart';
import 'build_social_post/build_social_post.dart';
import 'hiring_company/hiring_company_card.dart';
import 'interview/online_interview/live_interview_card.dart';
import 'interview/today_interview/today_interview_screen.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Sample data
  final List<PostData> posts = [
    PostData(
      userName: 'Ahmed Khan',
      userImage: 'A',
      userTrade: 'Mechanical Engineer',
      timeAgo: '2 hours ago',
      content:
      'Just got my visa approved for Saudi Arabia! Excited to start my new journey. Thanks to Gulf Connect for the support! 🇸🇦✈️',
      image: 'https://picsum.photos/400/200?random=1',
      likes: 45,
      comments: 12,
      shares: 8,
      isLiked: false,
    ),
    PostData(
      userName: 'Priya Sharma',
      userImage: 'P',
      userTrade: 'Software Developer',
      timeAgo: '4 hours ago',
      content:
      'Looking for job opportunities in Dubai. I have 5+ years of experience in full-stack development. Any leads would be appreciated! 🚀',
      image: null,
      likes: 23,
      comments: 15,
      shares: 5,
      isLiked: true,
    ),
    PostData(
      userName: 'Mohammed Ali',
      userImage: 'M',
      userTrade: 'Project Manager',
      timeAgo: '1 day ago',
      content:
      'Sharing my experience with the visa process for Qatar. It was smooth and well-guided. Feel free to ask any questions! 🇶🇦 #QatarVisa',
      image: 'https://picsum.photos/400/200?random=2',
      likes: 67,
      comments: 28,
      shares: 15,
      isLiked: false,
    ),
    PostData(
      userName: 'Sneha Patel',
      userImage: 'S',
      userTrade: 'Registered Nurse',
      timeAgo: '2 days ago',
      content:
      'I am looking for nurses for a hospital in Abu Dhabi. 3+ years experience required. Great salary and benefits! DM me for details. 🏥',
      image: null,
      likes: 34,
      comments: 19,
      shares: 42,
      isLiked: false,
    ),
  ];

  late PageController _adPageController;
  final int _currentAdIndex = 0;
  Timer? _adTimer;


  final List<NotificationData> notifications = [
    NotificationData(
      icon: Icons.check_circle_outline,
      color: Colors.green,
      title: 'Application Shortlisted',
      description:
      'Your application for Senior Developer at Tech Gulf was shortlisted',
      time: '10 min ago',
    ),
    NotificationData(
      icon: Icons.video_call_outlined,
      color: Colors.blue,
      title: 'Interview Scheduled',
      description:
      'Interview for Accountant position scheduled for tomorrow at 2 PM',
      time: '1 hour ago',
    ),
    NotificationData(
      icon: Icons.thumb_up_outlined,
      color: Colors.orange,
      title: 'Post Liked',
      description: 'Ahmed Khan liked your post about visa process',
      time: '3 hours ago',
    ),
    NotificationData(
      icon: Icons.comment_outlined,
      color: Colors.purple,
      title: 'New Comment',
      description: 'Priya Sharma commented on your post: "Congratulations!"',
      time: '5 hours ago',
    ),
    NotificationData(
      icon: Icons.work_outline,
      color: Colors.teal,
      title: 'New Job Match',
      description: 'We found 5 new jobs matching your profile',
      time: '1 day ago',
    ),
  ];

  final List<JobApplicationData> applications = [
    JobApplicationData(
      company: 'Tech Gulf Solutions',
      position: 'Senior Developer',
      location: 'Dubai, UAE',
      status: 'Shortlisted',
      statusColor: Colors.blue,
      appliedDate: '2 days ago',
    ),
    JobApplicationData(
      company: 'Saudi Engineering Co.',
      position: 'Mechanical Engineer',
      location: 'Riyadh, KSA',
      status: 'In Review',
      statusColor: Colors.orange,
      appliedDate: '5 days ago',
    ),
    JobApplicationData(
      company: 'Hamad Medical Corp',
      position: 'Nurse Manager',
      location: 'Doha, Qatar',
      status: 'Rejected',
      statusColor: Colors.red,
      appliedDate: '1 week ago',
    ),
  ];

  final List<InterviewData> todayInterviews = [
    InterviewData(
      company: 'Tech Gulf Solutions',
      position: 'Senior Developer',
      time: '2:00 PM',
      location: 'Online (Zoom)',
      interviewer: 'Mr. Rajesh Kumar',
      type: 'Technical Interview',
    ),
    InterviewData(
      company: 'Gulf Accounting LLC',
      position: 'Senior Accountant',
      time: '4:30 PM',
      location: 'Dubai Office',
      interviewer: 'Ms. Fatima Al-Mansoori',
      type: 'Final Round',
    ),
  ];




  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    final isWeb = screenWidth >= 900;
    final isTablet = screenWidth >= 600 && screenWidth < 900;
    final isMobile = screenWidth < 600;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          key: _scaffoldKey,
          drawer: isTablet ? _buildModernScrollableDrawer() : null,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: Appcolors.gradientColors,
                stops: const [0.0, 0.3, 0.6, 0.8, 1.0],
              ),
            ),
            child: SafeArea(
              // child: isWeb ? Parmotioncarousel() : _buildMobileLayout(),
              child: isWeb
                  ? WebLayout()
                  : _buildMobileLayout(),
            ),
          ),
        );
      },
    );
  }

  /// mobile layout

  Widget _buildMobileLayout() {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    // Hamburger Menu for Mobile
                    // InkWell(
                    //   onTap: () {
                    //     _scaffoldKey.currentState?.openDrawer();
                    //   },
                    //   child: Container(
                    //     padding: const EdgeInsets.all(8),
                    //     decoration: BoxDecoration(
                    //       color: Colors.white.withValues(alpha: 0.2),
                    //       shape: BoxShape.circle,
                    //     ),
                    //     child: const Icon(
                    //       Icons.menu,
                    //       color: Appcolors.white,
                    //       size: 24,
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello, User!',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Appcolors.white,
                            fontFamily: AppFonts.Logo_Font,
                          ),
                        ),
                        Text(
                          'Find your dream job in Gulf',
                          style: TextStyle(
                            fontSize: 13,
                            color: Appcolors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => NotificationScreen()));
                    },
                    child: Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: Appcolors.white,
                            size: 24,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              '5',
                              style: TextStyle(
                                color: Appcolors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ProfileScreen()));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.person_outline,
                        color: Appcolors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Main Content
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Appcolors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Parmotioncarousel(),
                  const SizedBox(height: 16),
                  /// company list
                  HiringCompanies(),

                  ///oline inerview
                  const SizedBox(height: 20),
                  Onlineinterviews(),  // <-- Add this line
                  const SizedBox(height: 20),

                  /// quick action
                  BuildQuickActions(),
                  const SizedBox(height: 20),

                  if (todayInterviews.isNotEmpty) ...[
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Today_InterviewScreen()));
                      },
                      child: _buildSectionHeader(
                        'Today\'s Interviews',
                        'View All',
                        Icons.today_outlined,
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Today_InterviewScreen()));
                      },
                      child: _buildTodayInterviews(),
                    ),
                    const SizedBox(height: 24),
                  ],
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => NotificationScreen()));
                    },
                    child: _buildSectionHeader(
                      'Notifications',
                      'View All',
                      Icons.notifications_outlined,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => NotificationScreen()));
                    },
                    child: BuildNotifications(),
                  ),
                  const SizedBox(height: 24),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  Aplay_Application_Screen()));
                    },
                    child: _buildSectionHeader(
                      'My Applications',
                      'View All',
                      Icons.work_outline,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  Aplay_Application_Screen()));
                    },
                    child: _buildJobApplications(),
                  ),

                  const SizedBox(height: 24),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CommunityScreen()));
                    },
                    child: _buildSectionHeader(
                      'Community Posts',
                      'View All',
                      Icons.people_outline,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CommunityScreen()));
                    },
                    child: BuildSocialPosts(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }





  /// online interview bottom sheet



  Widget _buildModernScrollableDrawer() {
    return Drawer(
      width: MediaQuery
          .of(context)
          .size
          .width * 0.85,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF077D38),
              Color(0xFF0A9D46),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Profile Header - Fixed at top
              Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Close button
                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Colors.white24,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Avatar with gradient border
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Colors.white,
                            Colors.yellow,
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.person,
                            color: Color(0xFF077D38),
                            size: 45,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Name
                    const Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Email
                    Text(
                      'john.doe@email.com',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Edit Profile Button
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.edit,
                            color: Color(0xFF077D38),
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Edit Profile',
                            style: TextStyle(
                              color: Color(0xFF077D38),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              // Scrollable Drawer Items
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 20),
                    child: Column(
                      children: [
                        // Section Header
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'MAIN MENU',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF999999),
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildModernDrawerItem(
                          icon: Icons.home_outlined,
                          title: 'Home',
                          onTap: () {
                            Navigator.pop(context);
                          },
                          isSelected: true,
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.description_outlined,
                          title: 'My CVs',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.gavel_outlined,
                          title: 'Visa Check',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.work_outline,
                          title: 'My Applications',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.today_outlined,
                          title: 'Today\'s Interviews',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        const SizedBox(height: 20),
                        // Divider with label
                        const Divider(color: Color(0xFFF0F0F0)),
                        const SizedBox(height: 16),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'MORE',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF999999),
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildModernDrawerItem(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.people_outline,
                          title: 'Community',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.settings_outlined,
                          title: 'Settings',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        _buildModernDrawerItem(
                          icon: Icons.help_outline,
                          title: 'Help & Support',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        const SizedBox(height: 20),
                        const Divider(color: Color(0xFFF0F0F0)),
                        const SizedBox(height: 12),
                        // Sign Out
                        _buildModernDrawerItem(
                          icon: Icons.logout,
                          title: 'Sign Out',
                          onTap: () {
                            Navigator.pop(context);
                            _showSignOutDialog();
                          },
                          isDestructive: true,
                        ),
                        const SizedBox(height: 16),
                        // Version
                        Center(
                          child: Text(
                            'Version 1.0.0',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isSelected = false,
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF077D38).withValues(alpha: 0.08)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: isSelected
            ? Border.all(
          color: const Color(0xFF077D38).withValues(alpha: 0.2),
          width: 1.5,
        )
            : null,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF077D38).withValues(alpha: 0.1)
                : Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: isDestructive
                ? Colors.red
                : isSelected
                ? const Color(0xFF077D38)
                : Colors.grey[600],
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isDestructive
                ? Colors.red
                : isSelected
                ? const Color(0xFF077D38)
                : Colors.grey[800],
          ),
        ),
        trailing: isSelected
            ? Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFF077D38),
            shape: BoxShape.circle,
          ),
        )
            : isDestructive
            ? null
            : Icon(
          Icons.chevron_right,
          color: Colors.grey[300],
          size: 20,
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  void _showSignOutDialog() {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text('Sign Out'),
            content: const Text('Are you sure you want to sign out?'),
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
                  Navigator.pushReplacementNamed(context, '/login');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Sign Out'),
              ),
            ],
          ),
    );
  }


  Widget _buildSectionHeader(String title, String actionText, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: Appcolors.primary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            actionText,
            style: TextStyle(
              color: Appcolors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTodayInterviews() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: todayInterviews.length,
      itemBuilder: (context, index) {
        final interview = todayInterviews[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.blue.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.video_call,
                  color: Colors.blue,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      interview.position,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      interview.company,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          interview.time,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          interview.location,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Join',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  Widget _buildJobApplications() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: applications.length,
      itemBuilder: (context, index) {
        final app = applications[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Appcolors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.business_center,
                  color: Appcolors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.position,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      app.company,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      app.location,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: app.statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: app.statusColor.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      app.status,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: app.statusColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    app.appliedDate,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


}

// Promotion Ad Model
class PromotionAd {
  final String title;
  final String subtitle;
  final String imageUrl;
  final Color backgroundColor;
  final String buttonText;
  final VoidCallback? onTap;

  PromotionAd({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.backgroundColor,
    required this.buttonText,
    this.onTap,
  });
}

// Hiring Company Model
class HiringCompany {
  final String name;
  final String logo;
  final String industry;
  final String location;
  final int positions;
  final Color color;

  HiringCompany({
    required this.name,
    required this.logo,
    required this.industry,
    required this.location,
    required this.positions,
    required this.color,
  });
}

// Data Models
class NotificationData {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final String time;

  NotificationData({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.time,
  });
}

class JobApplicationData {
  final String company;
  final String position;
  final String location;
  final String status;
  final Color statusColor;
  final String appliedDate;

  JobApplicationData({
    required this.company,
    required this.position,
    required this.location,
    required this.status,
    required this.statusColor,
    required this.appliedDate,
  });
}

class InterviewData {
  final String company;
  final String position;
  final String time;
  final String location;
  final String interviewer;
  final String type;

  InterviewData({
    required this.company,
    required this.position,
    required this.time,
    required this.location,
    required this.interviewer,
    required this.type,
  });
}

class PostData {
  final String userName;
  final String userImage;
  final String userTrade;
  final String timeAgo;
  final String content;
  final String? image;
  final int likes;
  final int comments;
  final int shares;
  bool isLiked;

  PostData({
    required this.userName,
    required this.userImage,
    required this.userTrade,
    required this.timeAgo,
    required this.content,
    this.image,
    required this.likes,
    required this.comments,
    required this.shares,
    this.isLiked = false,
  });
}



// Online Interview Model
class OnlineInterview {
  final String id;
  final String companyName;
  final String companyLogo;
  final String position;
  final String date;
  final String time;
  final String salary;
  final String location;
  final List<String> benefits;
  final int totalApplicants;
  final bool isLive;
  final String meetingLink;
  final String description;

  OnlineInterview({
    required this.id,
    required this.companyName,
    required this.companyLogo,
    required this.position,
    required this.date,
    required this.time,
    required this.salary,
    required this.location,
    required this.benefits,
    required this.totalApplicants,
    required this.isLive,
    required this.meetingLink,
    required this.description,
  });
}