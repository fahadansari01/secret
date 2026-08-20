// ==================== MODELS ====================
// models/saved_job_model.dart

class SavedJob {
  final String id;
  final String companyId;
  final String companyName;
  final String companyLogo;
  final String companyLicence;
  final String title;
  final String jobLocation;
  final String interviewDate;
  final String startTime;
  final String endTime;
  final String description;
  final List<String> requirements;
  final String salary;
  final String jobType;
  final DateTime savedDate;
  final DateTime postedDate;
  final int views;
  final int applications;
  final String? imageUrl;
  final String? companyPhone;
  final String? companyEmail;

  SavedJob({
    required this.id,
    required this.companyId,
    required this.companyName,
    required this.companyLogo,
    required this.companyLicence,
    required this.title,
    required this.jobLocation,
    required this.interviewDate,
    required this.startTime,
    required this.endTime,
    required this.description,
    required this.requirements,
    required this.salary,
    required this.jobType,
    required this.savedDate,
    required this.postedDate,
    this.views = 0,
    this.applications = 0,
    this.imageUrl,
    this.companyPhone,
    this.companyEmail,
  });

  factory SavedJob.fromJson(Map<String, dynamic> json) {
    return SavedJob(
      id: json['id'] ?? '',
      companyId: json['companyId'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      companyLicence: json['companyLicence'] ?? '',
      title: json['title'] ?? '',
      jobLocation: json['jobLocation'] ?? '',
      interviewDate: json['interviewDate'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      description: json['description'] ?? '',
      requirements: List<String>.from(json['requirements'] ?? []),
      salary: json['salary'] ?? '',
      jobType: json['jobType'] ?? '',
      savedDate: DateTime.parse(json['savedDate'] ?? DateTime.now().toIso8601String()),
      postedDate: DateTime.parse(json['postedDate'] ?? DateTime.now().toIso8601String()),
      views: json['views'] ?? 0,
      applications: json['applications'] ?? 0,
      imageUrl: json['imageUrl'],
      companyPhone: json['companyPhone'],
      companyEmail: json['companyEmail'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'companyLicence': companyLicence,
      'title': title,
      'jobLocation': jobLocation,
      'interviewDate': interviewDate,
      'startTime': startTime,
      'endTime': endTime,
      'description': description,
      'requirements': requirements,
      'salary': salary,
      'jobType': jobType,
      'savedDate': savedDate.toIso8601String(),
      'postedDate': postedDate.toIso8601String(),
      'views': views,
      'applications': applications,
      'imageUrl': imageUrl,
      'companyPhone': companyPhone,
      'companyEmail': companyEmail,
    };
  }
}