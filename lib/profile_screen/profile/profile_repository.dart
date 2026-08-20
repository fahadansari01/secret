// ==================== REPOSITORY ====================
// repositories/profile_repository.dart

import 'package:file_selector/file_selector.dart';
import 'package:secret/profile_screen/profile/profile_model.dart';


class ProfileRepository {
  Future<UserProfile> getUserProfile() async {
    return _getDummyProfile();
  }

  Future<UserProfile> getUserProfileById(String userId) async {
    return _getDummyProfile();
  }

  Future<void> updateProfile(UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> uploadCV(XFile file) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> deleteCV() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> updateSkills(List<String> skills) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  UserProfile _getDummyProfile() {
    return UserProfile(
      id: 'user_1',
      name: 'John Doe',
      email: 'john.doe@email.com',
      phone: '+971 50 123 4567',
      profileImage: 'J',
      trade: 'Flutter Developer',
      experience: '5+ years',
      location: 'Dubai, UAE',
      about: 'Passionate Flutter Developer with 5+ years of experience in building cross-platform mobile applications.',
      skills: ['Flutter', 'Dart', 'Firebase', 'REST API', 'BLoC', 'Provider', 'GetX'],
      cvUrl: 'https://example.com/cv.pdf',
      cvFileName: 'John_Doe_CV_2026.pdf',
      isVerified: true,
      followers: 234,
      following: 156,
      posts: 12,
      applicationsCount: 45,
      savedJobsCount: 23,
      rating: 4,
      joinedDate: DateTime.now().subtract(const Duration(days: 365)),
      dateOfBirth: '1990-05-15',
      gender: 'Male',
      nationality: 'Indian',
      languages: 'English, Hindi, Arabic (Basic)',
      education: 'Bachelor of Technology - Computer Science',
      currentCompany: 'Tech Gulf Solutions',
      previousCompany: 'Google Inc.',
      linkedinUrl: 'https://linkedin.com/in/johndoe',
      githubUrl: 'https://github.com/johndoe',
      portfolioUrl: 'https://johndoe.dev',
    );
  }
}