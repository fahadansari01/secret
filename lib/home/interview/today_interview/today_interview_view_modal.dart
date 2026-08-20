// ==================== VIEW MODEL ====================
// viewmodels/interview_viewmodel.dart

import 'package:flutter/cupertino.dart';
import '../../../home/interview/today_interview/today_interview_modal.dart';
import 'Today_interview_repository.dart';

class InterviewViewModel extends ChangeNotifier {
  final InterviewRepository _repository = InterviewRepository();

  List<InterviewModel> _todayInterviews = [];
  List<InterviewModel> get todayInterviews => _todayInterviews;

  List<InterviewModel> _upcomingInterviews = [];
  List<InterviewModel> get upcomingInterviews => _upcomingInterviews;

  List<InterviewModel> _filteredInterviews = [];
  List<InterviewModel> get filteredInterviews => _filteredInterviews;

  String _currentFilter = 'All';
  String get currentFilter => _currentFilter;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  void setFilter(String filter) {
    _currentFilter = filter;
    _applyFilter();
  }

  void _applyFilter() {
    if (_currentFilter == 'All') {
      _filteredInterviews = List.from(_todayInterviews);
    } else if (_currentFilter == 'Online') {
      _filteredInterviews = _todayInterviews.where((i) => i.isOnline).toList();
    } else if (_currentFilter == 'Offline') {
      _filteredInterviews = _todayInterviews.where((i) => !i.isOnline).toList();
    } else {
      _filteredInterviews = _todayInterviews.where((i) => i.status == _currentFilter).toList();
    }
    notifyListeners();
  }

  Future<void> loadInterviews() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _todayInterviews = await _repository.getTodayInterviews();
      _upcomingInterviews = await _repository.getUpcomingInterviews();
      _applyFilter();
    } catch (e) {
      _error = e.toString();
      _todayInterviews = [];
      _upcomingInterviews = [];
      _filteredInterviews = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateInterviewStatus(String id, String status) async {
    try {
      await _repository.updateInterviewStatus(id, status);
      final index = _todayInterviews.indexWhere((i) => i.id == id);
      if (index != -1) {
        _todayInterviews[index].status = status;
        _applyFilter();
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> cancelInterview(String id, String reason) async {
    try {
      await _repository.cancelInterview(id, reason);
      _todayInterviews.removeWhere((i) => i.id == id);
      _applyFilter();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  int get totalToday => _todayInterviews.length;
  int get completedCount => _todayInterviews.where((i) => i.status == 'Completed').length;
  int get scheduledCount => _todayInterviews.where((i) => i.status == 'Scheduled' || i.status == 'In Progress').length;
  int get onlineCount => _todayInterviews.where((i) => i.isOnline).length;
}
