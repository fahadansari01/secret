import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:secret/profile_screen/profile/profile_repository.dart';
import 'profile_model.dart';


class ProfileViewModel extends ChangeNotifier {
  final ProfileRepository _repository = ProfileRepository();

  UserProfile? _userProfile;
  UserProfile? get userProfile => _userProfile;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isEditing = false;
  bool get isEditing => _isEditing;

  bool _isViewingOtherProfile = false;
  bool get isViewingOtherProfile => _isViewingOtherProfile;

  String? _error;
  String? get error => _error;

  bool _isUploadingCV = false;
  bool get isUploadingCV => _isUploadingCV;

  final List<ProfileMenuItem> menuItems = [
    const ProfileMenuItem(
      id: 'applications',
      title: 'My Applications',
      icon: Icons.work_outline,
      route: '/applications',
      badge: '12',
    ),
    const ProfileMenuItem(
      id: 'saved_jobs',
      title: 'Saved Jobs',
      icon: Icons.bookmark_outline,
      route: '/saved_jobs',
      badge: '23',
    ),
    const ProfileMenuItem(
      id: 'interviews',
      title: 'My Interviews',
      icon: Icons.video_call_outlined,
      route: '/interviews',
      badge: '3',
    ),
    const ProfileMenuItem(
      id: 'cv_builder',
      title: 'CV Builder',
      icon: Icons.description_outlined,
      route: '/cv_builder',
    ),
    const ProfileMenuItem(
      id: 'visa_check',
      title: 'Visa Check',
      icon: Icons.gavel_outlined,
      route: '/visa-check',
    ),
    const ProfileMenuItem(
      id: 'notifications',
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      route: '/notifications',
      badge: '5',
    ),
    const ProfileMenuItem(
      id: 'settings',
      title: 'Settings',
      icon: Icons.settings_outlined,
      route: '/settings',
    ),
    const ProfileMenuItem(
      id: 'help&support',
      title: 'Help & Support',
      icon: Icons.help_outline,
      route: '/help&support',
    ),
  ];

  Future<void> loadProfile() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _userProfile = await _repository.getUserProfile();
      _isViewingOtherProfile = false;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadOtherProfile(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _userProfile = await _repository.getUserProfileById(userId);
      _isViewingOtherProfile = true;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile(UserProfile updatedProfile) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.updateProfile(updatedProfile);
      _userProfile = updatedProfile;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      _isEditing = false;
      notifyListeners();
    }
  }

  void toggleEditMode() {
    _isEditing = !_isEditing;
    notifyListeners();
  }

  Future<void> uploadCV(XFile file) async {
    _isUploadingCV = true;
    notifyListeners();

    try {
      await _repository.uploadCV( file);
      // After successful upload, update profile
      if (_userProfile != null) {
        _userProfile = _userProfile!.copyWith(
          cvUrl: 'https://example.com/cv_${DateTime.now().millisecondsSinceEpoch}.pdf',
          cvFileName: file.path.split('/').last,
        );
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isUploadingCV = false;
      notifyListeners();
    }
  }

  Future<void> deleteCV() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.deleteCV();
      if (_userProfile != null) {
        _userProfile = _userProfile!.copyWith(
          cvUrl: '',
          cvFileName: '',
        );
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.logout();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}