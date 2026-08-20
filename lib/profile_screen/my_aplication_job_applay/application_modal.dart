// ==================== MODELS ====================
// models/application_model.dart

class ApplicationModel {
  final String id;
  final String companyName;
  final String companyLogo;
  final String position;
  final String location;
  final String appliedDate;
  late final String status; // 'Applied', 'Under Review', 'Shortlisted', 'Interview Scheduled', 'Rejected', 'Accepted'
  final String jobType; // 'Full Time', 'Part Time', 'Contract', 'Remote'
  final String salary;
  final String experience;
  final List<String> skills;
  final Map<String, dynamic>? applicationDetails;
  final String? applicationNote;
  final List<ApplicationActivity> activities;
  final bool isRead;

  ApplicationModel({
    required this.id,
    required this.companyName,
    required this.companyLogo,
    required this.position,
    required this.location,
    required this.appliedDate,
    required this.status,
    required this.jobType,
    required this.salary,
    required this.experience,
    required this.skills,
    this.applicationDetails,
    this.applicationNote,
    required this.activities,
    this.isRead = false,
  });

  factory ApplicationModel.fromJson(Map<String, dynamic> json) {
    return ApplicationModel(
      id: json['id'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      position: json['position'] ?? '',
      location: json['location'] ?? '',
      appliedDate: json['appliedDate'] ?? '',
      status: json['status'] ?? 'Applied',
      jobType: json['jobType'] ?? 'Full Time',
      salary: json['salary'] ?? '',
      experience: json['experience'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      applicationDetails: json['applicationDetails'],
      applicationNote: json['applicationNote'],
      activities: (json['activities'] as List? ?? [])
          .map((a) => ApplicationActivity.fromJson(a))
          .toList(),
      isRead: json['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'position': position,
      'location': location,
      'appliedDate': appliedDate,
      'status': status,
      'jobType': jobType,
      'salary': salary,
      'experience': experience,
      'skills': skills,
      'applicationDetails': applicationDetails,
      'applicationNote': applicationNote,
      'activities': activities.map((a) => a.toJson()).toList(),
      'isRead': isRead,
    };
  }
}

class ApplicationActivity {
  final String id;
  final String type; // 'Applied', 'Reviewed', 'Shortlisted', 'Interview', 'Rejected', 'Accepted'
  final String title;
  final String description;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  ApplicationActivity({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    this.metadata,
  });

  factory ApplicationActivity.fromJson(Map<String, dynamic> json) {
    return ApplicationActivity(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      metadata: json['metadata'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'metadata': metadata,
    };
  }
}