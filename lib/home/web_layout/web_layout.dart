import 'package:flutter/material.dart';

import '../../main_screen.dart';
import '../../profile_screen/my_aplication_job_applay/application_screen_jobaplay.dart';
import '../../profile_screen/my_interview/my_interview_screen.dart';
import '../../profile_screen/visa_check/visa_check_screen.dart';
import '../../utility/app_fonts.dart';
import '../../utility/color_list.dart';
import '../build_job_application/build_job_application.dart';
import '../build_notification/build_notification.dart';
import '../build_social_post/build_social_post.dart';
import '../hiring_company/hiring_company_card.dart';
import '../interview/online_interview/live_interview_card.dart';
import '../interview/today_interview.dart';
import '../parmotion_slider/parmotion_carousel.dart';
import 'build_web_navitem.dart';


class WebLayout extends StatelessWidget{
  const WebLayout({super.key});

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [
        // Left Sidebar - Navigation
        Container(
          width: 280,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
              ),
            ],
          ),
          child: Column(
            children: [
              // Profile Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Appcolors.primary, Appcolors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          color: Appcolors.primary,
                          size: 40,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Fahad Ansari',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'john.doe@email.com',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Navigation Items
              buildWebNavItem(Icons.home_outlined, 'Home', true,onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MainScreen()));
              }),
              buildWebNavItem(Icons.description_outlined, 'My CVs', false,onTap: (){
                // Navigator.push(context, MaterialPageRoute(builder: (context)=>MainScreen()));
              }),
              buildWebNavItem(Icons.gavel_outlined, 'Visa Check', false,onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>VisaCheckScreen()));
              }),
              buildWebNavItem(Icons.work_outline, 'Applications', false,onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Aplay_Application_Screen()));
              }),
              buildWebNavItem(Icons.today_outlined, 'Interviews', false,onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MyInterviewsScreen()));
              }),
              const Spacer(),
              buildWebNavItem(Icons.logout, 'Sign Out', false, isDestructive: true,onTap: (){

              }),
            ],
          ),
        ),
        // Main Content
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Appcolors.white,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, User!',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Appcolors.primary,
                              fontFamily: AppFonts.Logo_Font,
                            ),
                          ),
                          Text(
                            'Find your dream job in Gulf',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          buildWebHeaderIcon(Icons.notifications_outlined, '5'),
                          const SizedBox(width: 12),
                          buildWebHeaderIcon(Icons.person_outline, null),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // 2-Column Grid for Web
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            /// slider home page
                            Parmotioncarousel(),
                            const SizedBox(height: 24),
                            /// kawn kawn si company hiring kar rahi hai uska list home page par show
                            HiringCompanies(),
                            const SizedBox(height: 24),
                            /// online interview
                            Onlineinterviews(),  // <-- Add this line
                            const SizedBox(height: 24),
                            /// quick action hai jo home page par dikhega
                            //BuildQuickActions(),
                            const SizedBox(height: 24),
                            /// comunitypost dikhega yaha par thoda sa
                            buildWebSection('Community Posts', Icons.people_outline, BuildSocialPosts()),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            buildWebSection('Today\'s Interviews', Icons.today_outlined, TodayInterviews()),
                            const SizedBox(height: 24),
                            buildWebSection('Notifications', Icons.notifications_outlined, BuildNotifications()),
                            const SizedBox(height: 24),
                            buildWebSection('My Applications', Icons.work_outline, BuildJobApplications()),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

}