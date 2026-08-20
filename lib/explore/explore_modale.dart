// ==================== MODELS ====================
// models/explore_model.dart

class ExploreJobPost {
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
  final DateTime postedDate;
  final int views;
  final int applications;
  final bool isApplied;
  final bool isSaved;
  final String? imageUrl;
  final String? companyPhone;
  final String? companyEmail;

  ExploreJobPost({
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
    required this.postedDate,
    this.views = 0,
    this.applications = 0,
    this.isApplied = false,
    this.isSaved = false,
    this.imageUrl,
    this.companyPhone,
    this.companyEmail,
  });

  ExploreJobPost copyWith({
    String? id,
    String? companyId,
    String? companyName,
    String? companyLogo,
    String? companyLicence,
    String? title,
    String? jobLocation,
    String? interviewDate,
    String? startTime,
    String? endTime,
    String? description,
    List<String>? requirements,
    String? salary,
    String? jobType,
    DateTime? postedDate,
    int? views,
    int? applications,
    bool? isApplied,
    bool? isSaved,
    String? imageUrl,
    String? companyPhone,
    String? companyEmail,
  }) {
    return ExploreJobPost(
      id: id ?? this.id,
      companyId: companyId ?? this.companyId,
      companyName: companyName ?? this.companyName,
      companyLogo: companyLogo ?? this.companyLogo,
      companyLicence: companyLicence ?? this.companyLicence,
      title: title ?? this.title,
      jobLocation: jobLocation ?? this.jobLocation,
      interviewDate: interviewDate ?? this.interviewDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      description: description ?? this.description,
      requirements: requirements ?? this.requirements,
      salary: salary ?? this.salary,
      jobType: jobType ?? this.jobType,
      postedDate: postedDate ?? this.postedDate,
      views: views ?? this.views,
      applications: applications ?? this.applications,
      isApplied: isApplied ?? this.isApplied,
      isSaved: isSaved ?? this.isSaved,
      imageUrl: imageUrl ?? this.imageUrl,
      companyPhone: companyPhone ?? this.companyPhone,
      companyEmail: companyEmail ?? this.companyEmail,
    );
  }

  factory ExploreJobPost.fromJson(Map<String, dynamic> json) {
    return ExploreJobPost(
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
      postedDate: DateTime.parse(
        json['postedDate'] ?? DateTime.now().toIso8601String(),
      ),
      views: json['views'] ?? 0,
      applications: json['applications'] ?? 0,
      isApplied: json['isApplied'] ?? false,
      isSaved: json['isSaved'] ?? false,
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
      'postedDate': postedDate.toIso8601String(),
      'views': views,
      'applications': applications,
      'isApplied': isApplied,
      'isSaved': isSaved,
      'imageUrl': imageUrl,
      'companyPhone': companyPhone,
      'companyEmail': companyEmail,
    };
  }
}

class CompanyProfile {
  final String id;
  final String name;
  final String logo;
  final String licenceNumber;
  final String city;
  final String state;
  final String address;
  final double rating;
  final int totalRatings;
  final int followers;
  final bool isFollowed;
  final String about;
  final List<String> specialties;
  final String establishedYear;
  final String website;
  final String email;
  final String phone;

  CompanyProfile({
    required this.id,
    required this.name,
    required this.logo,
    required this.licenceNumber,
    required this.city,
    required this.state,
    required this.address,
    required this.rating,
    required this.totalRatings,
    required this.followers,
    this.isFollowed = false,
    required this.about,
    required this.specialties,
    required this.establishedYear,
    required this.website,
    required this.email,
    required this.phone,
  });

  CompanyProfile copyWith({
    String? id,
    String? name,
    String? logo,
    String? licenceNumber,
    String? city,
    String? state,
    String? address,
    double? rating,
    int? totalRatings,
    int? followers,
    bool? isFollowed,
    String? about,
    List<String>? specialties,
    String? establishedYear,
    String? website,
    String? email,
    String? phone,
  }) {
    return CompanyProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      logo: logo ?? this.logo,
      licenceNumber: licenceNumber ?? this.licenceNumber,
      city: city ?? this.city,
      state: state ?? this.state,
      address: address ?? this.address,
      rating: rating ?? this.rating,
      totalRatings: totalRatings ?? this.totalRatings,
      followers: followers ?? this.followers,
      isFollowed: isFollowed ?? this.isFollowed,
      about: about ?? this.about,
      specialties: specialties ?? this.specialties,
      establishedYear: establishedYear ?? this.establishedYear,
      website: website ?? this.website,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  factory CompanyProfile.fromJson(Map<String, dynamic> json) {
    return CompanyProfile(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      licenceNumber: json['licenceNumber'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      address: json['address'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalRatings: json['totalRatings'] ?? 0,
      followers: json['followers'] ?? 0,
      isFollowed: json['isFollowed'] ?? false,
      about: json['about'] ?? '',
      specialties: List<String>.from(json['specialties'] ?? []),
      establishedYear: json['establishedYear'] ?? '',
      website: json['website'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'licenceNumber': licenceNumber,
      'city': city,
      'state': state,
      'address': address,
      'rating': rating,
      'totalRatings': totalRatings,
      'followers': followers,
      'isFollowed': isFollowed,
      'about': about,
      'specialties': specialties,
      'establishedYear': establishedYear,
      'website': website,
      'email': email,
      'phone': phone,
    };
  }
}

class UserRating {
  final String userId;
  final String userName;
  final String userImage;
  final double rating;
  final String review;
  final DateTime timestamp;

  UserRating({
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.rating,
    required this.review,
    required this.timestamp,
  });

  factory UserRating.fromJson(Map<String, dynamic> json) {
    return UserRating(
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      review: json['review'] ?? '',
      timestamp: DateTime.parse(
        json['timestamp'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'rating': rating,
      'review': review,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
