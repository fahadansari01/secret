// ==================== MODELS ====================
// models/interview_model.dart

class InterviewModel {
  final String id;
  final String companyId;
  final String companyName;
  final String companyLogo;
  final String companyLicence;
  final String position;
  final String interviewDate;
  final String startTime;
  final String endTime;
  final String location;
  final bool isOnline;
  final String? meetingLink;
  final String? meetingPassword;
  final String interviewerName;
  final String interviewerRole;
  final String type; // 'Technical', 'HR', 'Final', 'Online'
  final String status; // 'Scheduled', 'Completed', 'Cancelled', 'Rescheduled'
  final String? feedback;
  final DateTime scheduledDate;
  final DateTime? completedDate;

  InterviewModel({
    required this.id,
    required this.companyId,
    required this.companyName,
    required this.companyLogo,
    required this.companyLicence,
    required this.position,
    required this.interviewDate,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.isOnline,
    this.meetingLink,
    this.meetingPassword,
    required this.interviewerName,
    required this.interviewerRole,
    required this.type,
    required this.status,
    this.feedback,
    required this.scheduledDate,
    this.completedDate,
  });

  factory InterviewModel.fromJson(Map<String, dynamic> json) {
    return InterviewModel(
      id: json['id'] ?? '',
      companyId: json['companyId'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      companyLicence: json['companyLicence'] ?? '',
      position: json['position'] ?? '',
      interviewDate: json['interviewDate'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      location: json['location'] ?? '',
      isOnline: json['isOnline'] ?? false,
      meetingLink: json['meetingLink'],
      meetingPassword: json['meetingPassword'],
      interviewerName: json['interviewerName'] ?? '',
      interviewerRole: json['interviewerRole'] ?? '',
      type: json['type'] ?? 'Online',
      status: json['status'] ?? 'Scheduled',
      feedback: json['feedback'],
      scheduledDate: DateTime.parse(json['scheduledDate'] ?? DateTime.now().toIso8601String()),
      completedDate: json['completedDate'] != null
          ? DateTime.parse(json['completedDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'companyLicence': companyLicence,
      'position': position,
      'interviewDate': interviewDate,
      'startTime': startTime,
      'endTime': endTime,
      'location': location,
      'isOnline': isOnline,
      'meetingLink': meetingLink,
      'meetingPassword': meetingPassword,
      'interviewerName': interviewerName,
      'interviewerRole': interviewerRole,
      'type': type,
      'status': status,
      'feedback': feedback,
      'scheduledDate': scheduledDate.toIso8601String(),
      'completedDate': completedDate?.toIso8601String(),
    };
  }
}