// ==================== MODELS ====================
// models/interview_model.dart

class InterviewModel {
  final String id;
  final String companyName;
  final String companyLogo;
  final String position;
  final String location;
  final String time;
  final String nan;
  final String date;
  final String interviewerName;
  final String interviewerRole;
  final String interviewType; // 'Technical', 'HR', 'Final', 'Online'
  late final String status; // 'Scheduled', 'In Progress', 'Completed', 'Cancelled'
  final bool isOnline;
  final String? meetingLink;
  final String? meetingPassword;
  final String? phoneNumber;
  final String? address;
  final Map<String, dynamic>? additionalInfo;
  final String? notes;

  InterviewModel({
    required this.id,
    required this.companyName,
    required this.companyLogo,
    required this.position,
    required this.location,
    required this.nan,
    required this.time,
    required this.date,
    required this.interviewerName,
    required this.interviewerRole,
    required this.interviewType,
    required this.status,
    required this.isOnline,
    this.meetingLink,
    this.meetingPassword,
    this.phoneNumber,
    this.address,
    this.additionalInfo,
    this.notes,
  });

  factory InterviewModel.fromJson(Map<String, dynamic> json) {
    return InterviewModel(
      id: json['id'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      position: json['position'] ?? '',
      location: json['location'] ?? '',
      time: json['time'] ?? '',
      date: json['date'] ?? '',
      nan: json['nan'] ?? '',
      interviewerName: json['interviewerName'] ?? '',
      interviewerRole: json['interviewerRole'] ?? '',
      interviewType: json['interviewType'] ?? 'Online',
      status: json['status'] ?? 'Scheduled',
      isOnline: json['isOnline'] ?? false,
      meetingLink: json['meetingLink'],
      meetingPassword: json['meetingPassword'],
      phoneNumber: json['phoneNumber'],
      address: json['address'],
      additionalInfo: json['additionalInfo'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'position': position,
      'location': location,
      'time': time,
      'date': date,
      'interviewerName': interviewerName,
      'interviewerRole': interviewerRole,
      'interviewType': interviewType,
      'status': status,
      'isOnline': isOnline,
      'meetingLink': meetingLink,
      'meetingPassword': meetingPassword,
      'phoneNumber': phoneNumber,
      'address': address,
      'additionalInfo': additionalInfo,
      'notes': notes,
    };
  }
}