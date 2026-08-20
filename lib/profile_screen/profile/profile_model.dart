// ==================== MODELS ====================
// models/profile_model.dart

import 'package:flutter/cupertino.dart';

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final String trade;
  final String experience;
  final String location;
  final String about;
  final List<String> skills;
  final String cvUrl;
  final String cvFileName;
  final bool isVerified;
  final int followers;
  final int following;
  final int posts;
  final int applicationsCount;
  final int savedJobsCount;
  final int rating;
  final DateTime joinedDate;
  final String dateOfBirth;
  final String gender;
  final String nationality;
  final String languages;
  final String education;
  final String currentCompany;
  final String previousCompany;
  final String linkedinUrl;
  final String githubUrl;
  final String portfolioUrl;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.trade,
    required this.experience,
    required this.location,
    required this.about,
    required this.skills,
    required this.cvUrl,
    required this.cvFileName,
    this.isVerified = false,
    this.followers = 0,
    this.following = 0,
    this.posts = 0,
    this.applicationsCount = 0,
    this.savedJobsCount = 0,
    this.rating = 0,
    required this.joinedDate,
    this.dateOfBirth = '',
    this.gender = '',
    this.nationality = '',
    this.languages = '',
    this.education = '',
    this.currentCompany = '',
    this.previousCompany = '',
    this.linkedinUrl = '',
    this.githubUrl = '',
    this.portfolioUrl = '',
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profileImage'] ?? '',
      trade: json['trade'] ?? '',
      experience: json['experience'] ?? '',
      location: json['location'] ?? '',
      about: json['about'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      cvUrl: json['cvUrl'] ?? '',
      cvFileName: json['cvFileName'] ?? '',
      isVerified: json['isVerified'] ?? false,
      followers: json['followers'] ?? 0,
      following: json['following'] ?? 0,
      posts: json['posts'] ?? 0,
      applicationsCount: json['applicationsCount'] ?? 0,
      savedJobsCount: json['savedJobsCount'] ?? 0,
      rating: json['rating'] ?? 0,
      joinedDate: DateTime.parse(json['joinedDate'] ?? DateTime.now().toIso8601String()),
      dateOfBirth: json['dateOfBirth'] ?? '',
      gender: json['gender'] ?? '',
      nationality: json['nationality'] ?? '',
      languages: json['languages'] ?? '',
      education: json['education'] ?? '',
      currentCompany: json['currentCompany'] ?? '',
      previousCompany: json['previousCompany'] ?? '',
      linkedinUrl: json['linkedinUrl'] ?? '',
      githubUrl: json['githubUrl'] ?? '',
      portfolioUrl: json['portfolioUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'trade': trade,
      'experience': experience,
      'location': location,
      'about': about,
      'skills': skills,
      'cvUrl': cvUrl,
      'cvFileName': cvFileName,
      'isVerified': isVerified,
      'followers': followers,
      'following': following,
      'posts': posts,
      'applicationsCount': applicationsCount,
      'savedJobsCount': savedJobsCount,
      'rating': rating,
      'joinedDate': joinedDate.toIso8601String(),
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'nationality': nationality,
      'languages': languages,
      'education': education,
      'currentCompany': currentCompany,
      'previousCompany': previousCompany,
      'linkedinUrl': linkedinUrl,
      'githubUrl': githubUrl,
      'portfolioUrl': portfolioUrl,
    };
  }

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    String? trade,
    String? experience,
    String? location,
    String? about,
    List<String>? skills,
    String? cvUrl,
    String? cvFileName,
    bool? isVerified,
    int? followers,
    int? following,
    int? posts,
    int? applicationsCount,
    int? savedJobsCount,
    int? rating,
    DateTime? joinedDate,
    String? dateOfBirth,
    String? gender,
    String? nationality,
    String? languages,
    String? education,
    String? currentCompany,
    String? previousCompany,
    String? linkedinUrl,
    String? githubUrl,
    String? portfolioUrl,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      trade: trade ?? this.trade,
      experience: experience ?? this.experience,
      location: location ?? this.location,
      about: about ?? this.about,
      skills: skills ?? this.skills,
      cvUrl: cvUrl ?? this.cvUrl,
      cvFileName: cvFileName ?? this.cvFileName,
      isVerified: isVerified ?? this.isVerified,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      posts: posts ?? this.posts,
      applicationsCount: applicationsCount ?? this.applicationsCount,
      savedJobsCount: savedJobsCount ?? this.savedJobsCount,
      rating: rating ?? this.rating,
      joinedDate: joinedDate ?? this.joinedDate,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      nationality: nationality ?? this.nationality,
      languages: languages ?? this.languages,
      education: education ?? this.education,
      currentCompany: currentCompany ?? this.currentCompany,
      previousCompany: previousCompany ?? this.previousCompany,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      githubUrl: githubUrl ?? this.githubUrl,
      portfolioUrl: portfolioUrl ?? this.portfolioUrl,
    );
  }
}

class ProfileMenuItem {
  final String id;
  final String title;
  final IconData icon;
  final String route;
  final String? badge;

  const ProfileMenuItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.route,
    this.badge,
  });
}