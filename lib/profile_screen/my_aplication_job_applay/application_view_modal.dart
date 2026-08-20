// ==================== VIEW MODEL ====================
// viewmodels/application_viewmodel.dart

import 'package:flutter/cupertino.dart';

import 'aplication_repository.dart';
import 'application_modal.dart';

class ApplicationViewModel extends ChangeNotifier {
  final ApplicationRepository _repository = ApplicationRepository();

  List<ApplicationModel> _applications = [];
  List<ApplicationModel> get applications => _applications;

  List<ApplicationModel> _filteredApplications = [];
  List<ApplicationModel> get filteredApplications => _filteredApplications;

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
      _filteredApplications = List.from(_applications);
    } else {
      _filteredApplications = _applications.where((app) => app.status == _currentFilter).toList();
    }
    // Sort by latest first
    _filteredApplications.sort((a, b) => b.appliedDate.compareTo(a.appliedDate));
    notifyListeners();
  }

  Future<void> loadApplications() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _applications = await _repository.getApplications();
      _applyFilter();
    } catch (e) {
      _error = e.toString();
      _applications = [];
      _filteredApplications = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateApplicationStatus(String id, String status) async {
    try {
      await _repository.updateApplicationStatus(id, status);
      final index = _applications.indexWhere((app) => app.id == id);
      if (index != -1) {
        _applications[index].status = status;
        _applyFilter();
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> withdrawApplication(String id) async {
    try {
      await _repository.withdrawApplication(id);
      _applications.removeWhere((app) => app.id == id);
      _applyFilter();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  int get totalApplications => _applications.length;
  int get statusCount => _applications.where((app) => app.status == _currentFilter || _currentFilter == 'All').length;

  Map<String, int> get statusSummary {
    final summary = <String, int>{};
    for (var app in _applications) {
      summary[app.status] = (summary[app.status] ?? 0) + 1;
    }
    return summary;
  }
}