// ==================== VIEW MODEL ====================
// viewmodels/explore_viewmodel.dart

import 'package:flutter/cupertino.dart';
import 'explore_modale.dart';
import 'explore_repository.dart';

class ExploreViewModel extends ChangeNotifier {
  final ExploreRepository _repository = ExploreRepository();

  List<ExploreJobPost> _jobPosts = [];

  List<ExploreJobPost> get jobPosts => _jobPosts;

  List<ExploreJobPost> _filteredPosts = [];

  List<ExploreJobPost> get filteredPosts => _filteredPosts;

  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String? _error;

  String? get error => _error;

  CompanyProfile? _selectedCompany;

  CompanyProfile? get selectedCompany => _selectedCompany;

  List<UserRating> _companyRatings = [];

  List<UserRating> get companyRatings => _companyRatings;

  bool _isRatingLoading = false;

  bool get isRatingLoading => _isRatingLoading;

  ExploreJobPost? _selectedJobPost;

  ExploreJobPost? get selectedJobPost => _selectedJobPost;

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    _applyFilters();
  }

  void _applyFilters() {
    List<ExploreJobPost> filtered = List<ExploreJobPost>.from(_jobPosts);

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (post) =>
        post.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            post.companyName.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            post.jobLocation.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            post.jobType.toLowerCase().contains(_searchQuery.toLowerCase()),
      )
          .toList();
    }

    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((post) => post.jobType == _selectedFilter)
          .toList();
    }

    filtered.sort((a, b) => b.postedDate.compareTo(a.postedDate));

    _filteredPosts = filtered;
    notifyListeners();
  }

  Future<void> loadJobPosts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _jobPosts = await _repository.getJobPosts();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
      _jobPosts = [];
      _filteredPosts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> applyForJob(String jobId) async {
    try {
      await _repository.applyForJob(jobId);
      final index = _jobPosts.indexWhere((post) => post.id == jobId);
      if (index != -1) {
        _jobPosts[index] = _jobPosts[index].copyWith(
          isApplied: true,
          applications: _jobPosts[index].applications + 1,
        );
        _applyFilters();
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> toggleSaveJob(String jobId) async {
    final index = _jobPosts.indexWhere((post) => post.id == jobId);
    if (index == -1) return;

    final post = _jobPosts[index];
    final newIsSaved = !post.isSaved;

    _jobPosts[index] = post.copyWith(isSaved: newIsSaved);
    _applyFilters();

    try {
      await _repository.toggleSaveJob(jobId);
    } catch (e) {
      _jobPosts[index] = post;
      _applyFilters();
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> shareJob(String jobId) async {
    try {
      await _repository.shareJob(jobId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> loadCompanyProfile(String companyId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedCompany = await _repository.getCompanyProfile(companyId);
      _companyRatings = await _repository.getCompanyRatings(companyId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadJobDetails(String jobId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final index = _jobPosts.indexWhere((post) => post.id == jobId);
      if (index != -1) {
        _selectedJobPost = _jobPosts[index];
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFollowCompany(String companyId) async {
    if (_selectedCompany == null) return;

    final currentFollow = _selectedCompany!.isFollowed;
    _selectedCompany = _selectedCompany!.copyWith(
      isFollowed: !currentFollow,
      followers: currentFollow
          ? _selectedCompany!.followers - 1
          : _selectedCompany!.followers + 1,
    );
    notifyListeners();

    try {
      await _repository.toggleFollowCompany(companyId);
    } catch (e) {
      _selectedCompany = _selectedCompany!.copyWith(
        isFollowed: currentFollow,
        followers: currentFollow
            ? _selectedCompany!.followers + 1
            : _selectedCompany!.followers - 1,
      );
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> submitRating(
      String companyId,
      double rating,
      String review,
      ) async {
    _isRatingLoading = true;
    notifyListeners();

    try {
      await _repository.submitRating(companyId, rating, review);
      _companyRatings = await _repository.getCompanyRatings(companyId);
      if (_selectedCompany != null) {
        _selectedCompany = _selectedCompany!.copyWith(
          totalRatings: _selectedCompany!.totalRatings + 1,
          rating:
          ((_selectedCompany!.rating * _selectedCompany!.totalRatings) +
              rating) /
              (_selectedCompany!.totalRatings + 1),
        );
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isRatingLoading = false;
      notifyListeners();
    }
  }
}