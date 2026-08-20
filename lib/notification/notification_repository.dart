// ==================== REPOSITORY ====================
// repositories/notification_repository.dart


import 'notification_modale.dart';
import 'notification_util.dart';

class NotificationRepository {
  // For API implementation later
  Future<List<NotificationModel>> getNotifications() async {
    // TODO: Replace with actual API call
    // final response = await http.get(Uri.parse('https://api.example.com/notifications'));
    // return (response.data as List).map((json) => NotificationModel.fromJson(json)).toList();

    // Using dummy data for now
    return _getDummyNotifications();
  }

  Future<void> markAsRead(String notificationId) async {
    // TODO: Replace with actual API call
    // await http.post(Uri.parse('https://api.example.com/notifications/$notificationId/read'));

    // Simulating API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> markAllAsRead() async {
    // TODO: Replace with actual API call
    // await http.post(Uri.parse('https://api.example.com/notifications/mark-all-read'));

    // Simulating API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> deleteNotification(String notificationId) async {
    // TODO: Replace with actual API call
    // await http.delete(Uri.parse('https://api.example.com/notifications/$notificationId'));

    // Simulating API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Dummy data provider
  List<NotificationModel> _getDummyNotifications() {
    return [
      NotificationModel(
        id: '1',
        type: 'application',
        title: 'Application Shortlisted',
        description: 'Your application for Senior Developer at Tech Gulf Solutions has been shortlisted for the next round.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        isRead: false,
        action: NotificationAction(
          label: 'View Application',
          route: '/application-details',
          params: {
            'company': 'Tech Gulf Solutions',
            'position': 'Senior Developer',
            'status': 'Shortlisted',
          },
        ),
      ),
      NotificationModel(
        id: '2',
        type: 'interview',
        title: 'Interview Scheduled',
        description: 'Interview for Accountant position at Gulf Accounting LLC scheduled for tomorrow at 2:00 PM (Online)',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isRead: false,
        action: NotificationAction(
          label: 'Join Interview',
          route: '/interview-join',
          params: {
            'company': 'Gulf Accounting LLC',
            'position': 'Accountant',
            'time': '2:00 PM',
            'location': 'Online (Zoom)',
            'link': 'https://zoom.us/join',
          },
        ),
      ),
      NotificationModel(
        id: '3',
        type: 'social',
        title: 'Post Liked',
        description: 'Ahmed Khan liked your post about visa process for Qatar. Your post received 15 new likes.',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        isRead: true,
        action: NotificationAction(
          label: 'View Post',
          route: '/social-post',
          params: {
            'postId': 'post_123',
            'user': 'Ahmed Khan',
            'likes': 15,
          },
        ),
      ),
      NotificationModel(
        id: '4',
        type: 'social',
        title: 'New Comment',
        description: 'Priya Sharma commented on your post: "Congratulations on the visa approval! 🎉"',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        isRead: true,
        action: NotificationAction(
          label: 'Reply',
          route: '/social-post',
          params: {
            'postId': 'post_123',
            'user': 'Priya Sharma',
            'comment': 'Congratulations on the visa approval! 🎉',
          },
        ),
      ),
      NotificationModel(
        id: '5',
        type: 'job',
        title: 'New Job Match',
        description: 'We found 5 new job opportunities matching your profile in Dubai, UAE. Check them out now!',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
        action: NotificationAction(
          label: 'View Jobs',
          route: '/job-listings',
          params: {
            'count': 5,
            'location': 'Dubai, UAE',
            'jobs': ['Software Developer', 'Project Manager', 'Data Analyst'],
          },
        ),
      ),
      NotificationModel(
        id: '6',
        type: 'social',
        title: 'New Follower',
        description: 'Mohammed Ali started following you. Connect with them to expand your network.',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        isRead: true,
        action: NotificationAction(
          label: 'View Profile',
          route: '/user-profile',
          params: {
            'user': 'Mohammed Ali',
            'trade': 'Project Manager',
          },
        ),
      ),
      NotificationModel(
        id: '7',
        type: 'profile',
        title: 'CV Verification Complete',
        description: 'Your CV has been verified and is now visible to employers. Your profile completion is now 95%.',
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        isRead: true,
        action: NotificationAction(
          label: 'View Profile',
          route: '/profile',
          params: {
            'completion': '95%',
            'status': 'Verified',
          },
        ),
      ),
      NotificationModel(
        id: '8',
        type: 'application',
        title: 'Application Update',
        description: 'Saudi Engineering Co. has reviewed your application. They will contact you soon for an interview.',
        timestamp: DateTime.now().subtract(const Duration(days: 5)),
        isRead: true,
        action: NotificationAction(
          label: 'Track Application',
          route: '/application-track',
          params: {
            'company': 'Saudi Engineering Co.',
            'position': 'Mechanical Engineer',
            'status': 'Under Review',
          },
        ),
      ),
    ];
  }
}