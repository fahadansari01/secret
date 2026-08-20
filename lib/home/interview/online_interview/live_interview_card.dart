import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utility/color_list.dart';
import '../../home_screen.dart';
import 'live_online_interview_screen.dart';


class Onlineinterviews extends StatefulWidget {
  @override
  State<Onlineinterviews> createState() => _OnlineinterviewsState();
}

class _OnlineinterviewsState extends State<Onlineinterviews> {
  bool showAll = false;

  late final displayedInterviews = showAll
      ? onlineInterviews
      : onlineInterviews.take(6).toList();

  // Online Interviews list
  final List<OnlineInterview> onlineInterviews = [
    OnlineInterview(
      id: '1',
      companyName: 'Tech Gulf Solutions',
      companyLogo: 'T',
      position: 'Senior Flutter Developer',
      date: '15 Aug 2026',
      time: '10:00 AM - 11:30 AM',
      salary: 'AED 15,000 - 20,000',
      location: 'Dubai, UAE (Remote)',
      benefits: [
        'Health Insurance',
        'Annual Bonus',
        'Flexible Hours',
        'Remote Work',
      ],
      totalApplicants: 34,
      isLive: true,
      meetingLink: 'https://zoom.us/join/123456',
      description:
      'Looking for experienced Flutter developers with 3+ years experience in mobile app development.',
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
      benefits: [
        'Accommodation',
        'Transport',
        'Medical Insurance',
        'Annual Leave',
      ],
      totalApplicants: 56,
      isLive: false,
      meetingLink: 'https://zoom.us/join/789012',
      description:
      'Urgently hiring Mechanical Engineers for oil & gas projects in Saudi Arabia. Urgently hiring Mechanical Engineers for oil & gas projects in Saudi Arabia.',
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
      benefits: [
        'Housing Allowance',
        'Education Allowance',
        'Annual Bonus',
        'Health Insurance',
      ],
      totalApplicants: 28,
      isLive: false,
      meetingLink: 'https://zoom.us/join/345678',
      description:
      'Seeking experienced Aviation Managers with 5+ years experience in airport operations.',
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
      description:
      'Project Manager needed for major energy projects in Qatar. Experience in energy sector required.',
    ),
    OnlineInterview(
      id: '5',
      companyName: 'Tech Gulf Solutions',
      companyLogo: 'T',
      position: 'Senior Flutter Developer',
      date: '15 Aug 2026',
      time: '10:00 AM - 11:30 AM',
      salary: 'AED 15,000 - 20,000',
      location: 'Dubai, UAE (Remote)',
      benefits: [
        'Health Insurance',
        'Annual Bonus',
        'Flexible Hours',
        'Remote Work',
      ],
      totalApplicants: 34,
      isLive: false,
      meetingLink: 'https://zoom.us/join/123456',
      description:
      'Looking for experienced Flutter developers with 3+ years experience in mobile app development.',
    ),
    OnlineInterview(
      id: '6',
      companyName: 'Tech Gulf Solutions',
      companyLogo: 'T',
      position: 'Senior Flutter Developer',
      date: '15 Aug 2026',
      time: '10:00 AM - 11:30 AM',
      salary: 'AED 15,000 - 20,000',
      location: 'Dubai, UAE (Remote)',
      benefits: [
        'Health Insurance',
        'Annual Bonus',
        'Flexible Hours',
        'Remote Work',
      ],
      totalApplicants: 34,
      isLive: true,
      meetingLink: 'https://zoom.us/join/123456',
      description:
      'Looking for experienced Flutter developers with 3+ years experience in mobile app development.',
    ),
    OnlineInterview(
      id: '7',
      companyName: 'Tech Gulf Solutions',
      companyLogo: 'T',
      position: 'Senior Flutter Developer',
      date: '15 Aug 2026 - 18 Aug 2026',
      time: '10:00 AM - 11:30 AM',
      salary: 'AED 15,000 - 20,000',
      location: 'Dubai, UAE (Remote)',
      benefits: [
        'Health Insurance',
        'Annual Bonus',
        'Flexible Hours',
        'Remote Work',
      ],
      totalApplicants: 34,
      isLive: true,
      meetingLink: 'https://zoom.us/join/123456',
      description:
      'Looking for experienced Flutter developers with 3+ years experience in mobile app development.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.video_call,
                    color: Colors.green,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Online Interviews',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'LIVE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LiveOnlineInterviewScreen(),
                    ),
                  );
                },
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: Appcolors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 345,
          child: ListView.builder(
            // shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: showAll
                ? onlineInterviews.length
                : onlineInterviews.take(6).length,
            itemBuilder: (context, index) {
              final interview = onlineInterviews[index];
              return Container(
                width: 330,
                margin: const EdgeInsets.only(right: 12, bottom: 12),
                //margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: interview.isLive
                      ? Colors.green.withValues(alpha: 0.05)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: interview.isLive
                        ? Colors.green.withValues(alpha: 0.3)
                        : Colors.grey[200]!,
                    width: interview.isLive ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header: Company & Position
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Appcolors.primary,
                                  Appcolors.secondary,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                interview.companyLogo,
                                style: const TextStyle(
                                  fontSize: 20,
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
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1A1A1A),
                                  ),
                                ),
                                Text(
                                  interview.companyName,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (interview.isLive)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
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
                              child: const Text(
                                'Live Now',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Details Grid
                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailChip(
                              Icons.calendar_today,
                              interview.date,
                            ),
                          ),
                          Expanded(
                            child: _buildDetailChip(
                              Icons.access_time,
                              interview.time,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailChip(
                              Icons.monetization_on,
                              interview.salary,
                            ),
                          ),
                          Expanded(
                            child: _buildDetailChip(
                              Icons.location_on,
                              interview.location,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Benefits
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: interview.benefits.map((benefit) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Appcolors.primary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              benefit,
                              style: TextStyle(
                                fontSize: 11,
                                color: Appcolors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),

                      // Description
                      Text(
                        interview.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Footer: Applicants + Join Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.people_outline,
                                  size: 16,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${interview.totalApplicants} applicants',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${(interview.totalApplicants * 0.3).round()} joined',
                                    style: TextStyle(
                                      fontSize: 11,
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
                              // Join interview logic
                              _showJoinDialog(context, interview);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: interview.isLive
                                  ? Colors.green
                                  : Appcolors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 0,
                            ),
                            icon: Icon(
                              interview.isLive
                                  ? Icons.play_arrow
                                  : Icons.event_available,
                              size: 16,
                            ),
                            label: Text(
                              interview.isLive ? 'Join Now' : 'Register',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

Widget _buildDetailChip(IconData icon, String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[500]),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}

void _showJoinDialog(BuildContext context, OnlineInterview interview) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Appcolors.primary, Appcolors.secondary],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                interview.companyLogo,
                style: const TextStyle(
                  fontSize: 18,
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
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            interview.companyName,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 8),
              Expanded(child: Text(interview.date)),
              const SizedBox(width: 8),
              Icon(Icons.access_time, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 8),
              Expanded(child: Text(interview.time)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.monetization_on, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 8),
              Text(interview.salary),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Benefits:',
            style: TextStyle(
              fontSize: 14,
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Appcolors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  benefit,
                  style: TextStyle(
                    fontSize: 12,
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
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            interview.description,
            style: TextStyle(
              fontSize: 13,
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
            child: Row(
              children: [
                Icon(Icons.people_outline, color: Colors.green[700], size: 16),
                const SizedBox(width: 8),
                Text(
                  '${interview.totalApplicants} people have applied',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${(interview.totalApplicants * 0.3).round()} joined',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.blue[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '✅ You have registered for ${interview.position} at ${interview.companyName}',
                ),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 3),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: interview.isLive
                ? Colors.green
                : Appcolors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(interview.isLive ? 'Join Interview Now' : 'Register Now'),
        ),
      ],
    ),
  );
}

// Auto Scroll Card Widget - Add this after imports
class AutoScrollCards extends StatefulWidget {
  final List<Widget> children;
  final double speed; // Lower = faster

  const AutoScrollCards({super.key, required this.children, this.speed = 30});

  @override
  State<AutoScrollCards> createState() => _AutoScrollCardsState();
}

class _AutoScrollCardsState extends State<AutoScrollCards>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(
        milliseconds: widget.children.length * widget.speed ~/ 1,
      ),
      vsync: this,
    )..repeat();

    _animation = Tween<Offset>(
      begin: const Offset(1.0, 0),
      end: const Offset(-1.0, 0),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: SizedBox(
        height: 345,
        child: SlideTransition(
          position: _animation,
          child: Row(
            children: [
              ...widget.children,
              ...widget.children, // Duplicate for seamless loop
            ],
          ),
        ),
      ),
    );
  }
}
