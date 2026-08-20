// ==================== VIEW MODEL ====================
// viewmodels/saved_jobs_viewmodel.dart

import 'package:flutter/cupertino.dart';
import 'package:secret/profile_screen/saved_jobs/save_jobs_repository.dart';
import 'package:secret/profile_screen/saved_jobs/saved_jobs_model.dart';

class SavedJobsViewModel extends ChangeNotifier {
  final SavedJobsRepository _repository = SavedJobsRepository();

  List<SavedJob> _savedJobs = [];
  List<SavedJob> get savedJobs => _savedJobs;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isDeleting = false;
  bool get isDeleting => _isDeleting;

  String? _error;
  String? get error => _error;

  Future<void> loadSavedJobs() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _savedJobs = await _repository.getSavedJobs();
    } catch (e) {
      _error = e.toString();
      _savedJobs = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> removeSavedJob(String jobId) async {
    _isDeleting = true;
    notifyListeners();

    try {
      await _repository.removeSavedJob(jobId);
      _savedJobs.removeWhere((job) => job.id == jobId);
      _isDeleting = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isDeleting = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> clearAllSavedJobs() async {
    _isDeleting = true;
    notifyListeners();

    try {
      await _repository.clearAllSavedJobs();
      _savedJobs.clear();
      _isDeleting = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isDeleting = false;
      notifyListeners();
      return false;
    }
  }

  int get totalSaved => _savedJobs.length;
}