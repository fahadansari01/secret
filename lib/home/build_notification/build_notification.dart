import 'package:flutter/material.dart';

import '../home_screen.dart';



class BuildNotifications extends StatefulWidget {
  const BuildNotifications({super.key});

  @override
  State<BuildNotifications> createState() => _BuildNotificationsState();
}

class _BuildNotificationsState extends State<BuildNotifications> {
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
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: notifications.length > 3 ? 3 : notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: notification.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  notification.icon,
                  color: notification.color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      notification.description,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      notification.time,
                      style: TextStyle(fontSize: 11, color: Colors.grey[400]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
