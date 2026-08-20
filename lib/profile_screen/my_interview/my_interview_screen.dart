import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utility/app_fonts.dart';
import '../../utility/color_list.dart';


// ==================== MODELS ====================
// models/interview_model.dart

class InterviewModel {
  final String id;
  final String companyId;
  final String companyName;
  final String companyLogo;
  final String companyLicence;
  final String position;
  final String interviewDate;
  final String startTime;
  final String endTime;
  final String location;
  final bool isOnline;
  final String? meetingLink;
  final String? meetingPassword;
  final String interviewerName;
  final String interviewerRole;
  final String type; // 'Technical', 'HR', 'Final', 'Online'
  final String status; // 'Scheduled', 'Completed', 'Cancelled', 'Rescheduled'
  final String? feedback;
  final DateTime scheduledDate;
  final DateTime? completedDate;

  InterviewModel({
    required this.id,
    required this.companyId,
    required this.companyName,
    required this.companyLogo,
    required this.companyLicence,
    required this.position,
    required this.interviewDate,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.isOnline,
    this.meetingLink,
    this.meetingPassword,
    required this.interviewerName,
    required this.interviewerRole,
    required this.type,
    required this.status,
    this.feedback,
    required this.scheduledDate,
    this.completedDate,
  });

  factory InterviewModel.fromJson(Map<String, dynamic> json) {
    return InterviewModel(
      id: json['id'] ?? '',
      companyId: json['companyId'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      companyLicence: json['companyLicence'] ?? '',
      position: json['position'] ?? '',
      interviewDate: json['interviewDate'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      location: json['location'] ?? '',
      isOnline: json['isOnline'] ?? false,
      meetingLink: json['meetingLink'],
      meetingPassword: json['meetingPassword'],
      interviewerName: json['interviewerName'] ?? '',
      interviewerRole: json['interviewerRole'] ?? '',
      type: json['type'] ?? 'Online',
      status: json['status'] ?? 'Scheduled',
      feedback: json['feedback'],
      scheduledDate: DateTime.parse(json['scheduledDate'] ?? DateTime.now().toIso8601String()),
      completedDate: json['completedDate'] != null
          ? DateTime.parse(json['completedDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'companyLicence': companyLicence,
      'position': position,
      'interviewDate': interviewDate,
      'startTime': startTime,
      'endTime': endTime,
      'location': location,
      'isOnline': isOnline,
      'meetingLink': meetingLink,
      'meetingPassword': meetingPassword,
      'interviewerName': interviewerName,
      'interviewerRole': interviewerRole,
      'type': type,
      'status': status,
      'feedback': feedback,
      'scheduledDate': scheduledDate.toIso8601String(),
      'completedDate': completedDate?.toIso8601String(),
    };
  }
}

// ==================== REPOSITORY ====================
// repositories/interview_repository.dart

class InterviewRepository {
  Future<List<InterviewModel>> getInterviews() async {
    await Future.delayed(const Duration(seconds: 1));
    return _getDummyInterviews();
  }

  Future<void> cancelInterview(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> rescheduleInterview(String id, Map<String, dynamic> newSchedule) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> joinInterview(String meetingLink) async {
    // In real app, open meeting link
    await Future.delayed(const Duration(milliseconds: 300));
  }

  List<InterviewModel> _getDummyInterviews() {
    return [
      InterviewModel(
        id: 'i1',
        companyId: 'c1',
        companyName: 'Tech Gulf Solutions',
        companyLogo: 'T',
        companyLicence: 'TGS-2024-001',
        position: 'Senior Flutter Developer',
        interviewDate: '2026-07-15',
        startTime: '10:00 AM',
        endTime: '11:30 AM',
        location: 'Online (Zoom)',
        isOnline: true,
        meetingLink: 'https://zoom.us/j/123456789',
        meetingPassword: '123456',
        interviewerName: 'Mr. Rajesh Kumar',
        interviewerRole: 'Technical Lead',
        type: 'Technical',
        status: 'Scheduled',
        scheduledDate: DateTime.now().subtract(const Duration(days: 3)),
      ),
      InterviewModel(
        id: 'i2',
        companyId: 'c3',
        companyName: 'Hamad Medical Corp',
        companyLogo: 'H',
        companyLicence: 'HMC-2024-012',
        position: 'Registered Nurse',
        interviewDate: '2026-07-18',
        startTime: '2:00 PM',
        endTime: '3:00 PM',
        location: 'Doha Office - Medical City',
        isOnline: false,
        meetingLink: null,
        interviewerName: 'Ms. Sarah Johnson',
        interviewerRole: 'Head of Nursing',
        type: 'HR',
        status: 'Scheduled',
        scheduledDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
      InterviewModel(
        id: 'i3',
        companyId: 'c2',
        companyName: 'Saudi Engineering Co.',
        companyLogo: 'S',
        companyLicence: 'SEC-2024-045',
        position: 'Mechanical Engineer',
        interviewDate: '2026-07-10',
        startTime: '11:00 AM',
        endTime: '12:30 PM',
        location: 'Online (Teams)',
        isOnline: true,
        meetingLink: 'https://teams.microsoft.com/join/789012',
        meetingPassword: '789012',
        interviewerName: 'Dr. Abdullah Al-Saud',
        interviewerRole: 'Engineering Director',
        type: 'Technical',
        status: 'Completed',
        scheduledDate: DateTime.now().subtract(const Duration(days: 7)),
        completedDate: DateTime.now().subtract(const Duration(days: 2)),
        feedback: 'Strong technical skills. Good communication. Proceed to final round.',
      ),
      InterviewModel(
        id: 'i4',
        companyId: 'c5',
        companyName: 'Gulf Tech Innovations',
        companyLogo: 'G',
        companyLicence: 'GTI-2024-034',
        position: 'Full Stack Developer',
        interviewDate: '2026-07-20',
        startTime: '9:00 AM',
        endTime: '10:00 AM',
        location: 'Online (Google Meet)',
        isOnline: true,
        meetingLink: 'https://meet.google.com/abc-def-ghi',
        meetingPassword: '111222',
        interviewerName: 'Mr. Ahmad Hassan',
        interviewerRole: 'CTO',
        type: 'Final',
        status: 'Scheduled',
        scheduledDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
      InterviewModel(
        id: 'i5',
        companyId: 'c4',
        companyName: 'Gulf Accounting LLC',
        companyLogo: 'G',
        companyLicence: 'GAL-2024-078',
        position: 'Senior Accountant',
        interviewDate: '2026-07-08',
        startTime: '3:00 PM',
        endTime: '4:00 PM',
        location: 'Abu Dhabi Office - Al Maryah Island',
        isOnline: false,
        meetingLink: null,
        interviewerName: 'Ms. Fatima Al-Mansoori',
        interviewerRole: 'Finance Director',
        type: 'HR',
        status: 'Cancelled',
        scheduledDate: DateTime.now().subtract(const Duration(days: 4)),
        feedback: 'Candidate requested to reschedule. Waiting for new date.',
      ),
      InterviewModel(
        id: 'i6',
        companyId: 'c6',
        companyName: 'Dubai Construction LLC',
        companyLogo: 'D',
        companyLicence: 'DCL-2024-056',
        position: 'Project Manager',
        interviewDate: '2026-07-12',
        startTime: '10:30 AM',
        endTime: '12:00 PM',
        location: 'Online (Zoom)',
        isOnline: true,
        meetingLink: 'https://zoom.us/j/456789123',
        meetingPassword: '456789',
        interviewerName: 'Mr. Mohammed Al-Maktoum',
        interviewerRole: 'CEO',
        type: 'Final',
        status: 'Completed',
        scheduledDate: DateTime.now().subtract(const Duration(days: 6)),
        completedDate: DateTime.now().subtract(const Duration(days: 4)),
        feedback: 'Excellent candidate. Strong leadership skills. Offered the position.',
      ),
    ];
  }
}

// ==================== VIEW MODEL ====================
// viewmodels/interview_viewmodel.dart

class InterviewViewModel extends ChangeNotifier {
  final InterviewRepository _repository = InterviewRepository();

  List<InterviewModel> _interviews = [];
  List<InterviewModel> get interviews => _interviews;

  List<InterviewModel> _upcomingInterviews = [];
  List<InterviewModel> get upcomingInterviews => _upcomingInterviews;

  List<InterviewModel> _pastInterviews = [];
  List<InterviewModel> get pastInterviews => _pastInterviews;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isProcessing = false;
  bool get isProcessing => _isProcessing;

  String? _error;
  String? get error => _error;

  String _selectedFilter = 'All';
  String get selectedFilter => _selectedFilter;

  Future<void> loadInterviews() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _interviews = await _repository.getInterviews();
      _filterInterviews();
    } catch (e) {
      _error = e.toString();
      _interviews = [];
      _upcomingInterviews = [];
      _pastInterviews = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    _filterInterviews();
  }

  void _filterInterviews() {
    // Get upcoming (Scheduled) and past (Completed/Cancelled) interviews
    _upcomingInterviews = _interviews
        .where((interview) => interview.status == 'Scheduled' || interview.status == 'Rescheduled')
        .toList()
      ..sort((a, b) => a.interviewDate.compareTo(b.interviewDate));

    _pastInterviews = _interviews
        .where((interview) => interview.status == 'Completed' || interview.status == 'Cancelled')
        .toList()
      ..sort((a, b) => b.interviewDate.compareTo(a.interviewDate));

    // Apply filter
    if (_selectedFilter != 'All') {
      if (_selectedFilter == 'Upcoming') {
        // Already filtered
      } else if (_selectedFilter == 'Past') {
        // Already filtered
      }
    }

    notifyListeners();
  }

  Future<bool> cancelInterview(String id) async {
    _isProcessing = true;
    notifyListeners();

    try {
      await _repository.cancelInterview(id);
      final index = _interviews.indexWhere((interview) => interview.id == id);
      if (index != -1) {
        _interviews[index] = InterviewModel(
          id: _interviews[index].id,
          companyId: _interviews[index].companyId,
          companyName: _interviews[index].companyName,
          companyLogo: _interviews[index].companyLogo,
          companyLicence: _interviews[index].companyLicence,
          position: _interviews[index].position,
          interviewDate: _interviews[index].interviewDate,
          startTime: _interviews[index].startTime,
          endTime: _interviews[index].endTime,
          location: _interviews[index].location,
          isOnline: _interviews[index].isOnline,
          meetingLink: _interviews[index].meetingLink,
          meetingPassword: _interviews[index].meetingPassword,
          interviewerName: _interviews[index].interviewerName,
          interviewerRole: _interviews[index].interviewerRole,
          type: _interviews[index].type,
          status: 'Cancelled',
          feedback: _interviews[index].feedback,
          scheduledDate: _interviews[index].scheduledDate,
          completedDate: DateTime.now(),
        );
        _filterInterviews();
      }
      _isProcessing = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isProcessing = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> joinInterview(String meetingLink) async {
    try {
      await _repository.joinInterview(meetingLink);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  int get upcomingCount => _upcomingInterviews.length;
  int get pastCount => _pastInterviews.length;
  int get totalCount => _interviews.length;
}

// ==================== SCREENS ====================
// screens/my_interviews_screen.dart


class MyInterviewsScreen extends StatelessWidget {
  const MyInterviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => InterviewViewModel()..loadInterviews(),
      child: const _MyInterviewsScreenContent(),
    );
  }
}

class _MyInterviewsScreenContent extends StatefulWidget {
  const _MyInterviewsScreenContent();

  @override
  State<_MyInterviewsScreenContent> createState() => _MyInterviewsScreenContentState();
}

class _MyInterviewsScreenContentState extends State<_MyInterviewsScreenContent> {
  bool _isWeb = false;

  @override
  void initState() {
    super.initState();
    _isWeb = Platform.isWindows || Platform.isMacOS || Platform.isLinux;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<InterviewViewModel>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: Appcolors.gradientColors,
            stops: const [0.0, 0.3, 0.6, 0.8, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context, viewModel),
              const SizedBox(height: 12),
              _buildStatsBar(viewModel),
              const SizedBox(height: 12),
              _buildFilterTabs(viewModel),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: _buildContent(viewModel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, InterviewViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
            tooltip: 'Back',
          ),
          const Expanded(
            child: Text(
              'My Interviews',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: AppFonts.Logo_Font,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildStatsBar(InterviewViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildStatChip(
            Icons.event_available_outlined,
            '${viewModel.totalCount}',
            'Total',
            Colors.white,
          ),
          const SizedBox(width: 12),
          _buildStatChip(
            Icons.schedule_outlined,
            '${viewModel.upcomingCount}',
            'Upcoming',
            Colors.greenAccent,
          ),
          const SizedBox(width: 12),
          _buildStatChip(
            Icons.check_circle_outlined,
            '${viewModel.pastCount}',
            'Past',
            Colors.blueAccent,
          ),
          const Spacer(),
          if (viewModel.isLoading)
            const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatChip(IconData icon, String value, String label, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: textColor.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs(InterviewViewModel viewModel) {
    final filters = ['All', 'Upcoming', 'Past'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = viewModel.selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => viewModel.setFilter(filter),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Appcolors.primary : Colors.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(InterviewViewModel viewModel) {
    if (viewModel.isLoading && viewModel.interviews.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (viewModel.error != null) {
      return _buildErrorState(viewModel.error!);
    }

    // Get filtered list based on selected filter
    List<InterviewModel> filteredList = [];
    if (viewModel.selectedFilter == 'All') {
      filteredList = viewModel.interviews;
    } else if (viewModel.selectedFilter == 'Upcoming') {
      filteredList = viewModel.upcomingInterviews;
    } else if (viewModel.selectedFilter == 'Past') {
      filteredList = viewModel.pastInterviews;
    }

    if (filteredList.isEmpty) {
      return _buildEmptyState(viewModel.selectedFilter);
    }

    if (_isWeb && filteredList.length > 2) {
      return _buildWebGrid(viewModel, filteredList);
    } else {
      return _buildMobileList(viewModel, filteredList);
    }
  }

  Widget _buildMobileList(InterviewViewModel viewModel, List<InterviewModel> interviews) {
    return RefreshIndicator(
      onRefresh: () => viewModel.loadInterviews(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: interviews.length,
        itemBuilder: (context, index) {
          final interview = interviews[index];
          return _buildInterviewCard(context, interview, viewModel);
        },
      ),
    );
  }

  Widget _buildWebGrid(InterviewViewModel viewModel, List<InterviewModel> interviews) {
    return RefreshIndicator(
      onRefresh: () => viewModel.loadInterviews(),
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 400,
          childAspectRatio: 0.8,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: interviews.length,
        itemBuilder: (context, index) {
          final interview = interviews[index];
          return _buildInterviewCard(context, interview, viewModel);
        },
      ),
    );
  }

  Widget _buildInterviewCard(
      BuildContext context,
      InterviewModel interview,
      InterviewViewModel viewModel,
      ) {
    final statusColor = _getStatusColor(interview.status);
    final typeIcon = _getTypeIcon(interview.type);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Company Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Appcolors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      interview.companyLogo,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        interview.companyName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            size: 12,
                            color: Appcolors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Lic: ${interview.companyLicence}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: statusColor.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    interview.status,
                    style: TextStyle(
                      fontSize: 10,
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Interview Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  interview.position,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Wrap(
                  children: [
                    _buildInfoChip(Icons.calendar_today_outlined, interview.interviewDate),
                    const SizedBox(width: 6),
                    _buildInfoChip(Icons.access_time, interview.startTime),
                    const SizedBox(width: 6),
                    _buildInfoChip(
                      interview.isOnline ? Icons.video_call_outlined : Icons.location_on_outlined,
                      interview.isOnline ? 'Online' : interview.location,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      typeIcon,
                      size: 14,
                      color: Appcolors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      interview.type,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      Icons.person_outline,
                      size: 14,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      interview.interviewerName,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Action Buttons
                if (interview.status == 'Scheduled')
                  Row(
                    children: [
                      if (interview.isOnline)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _joinInterview(context, interview, viewModel);
                            },
                            icon: const Icon(Icons.video_call, size: 16),
                            label: const Text('Join'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      if (!interview.isOnline)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _showLocation(context, interview);
                            },
                            icon: const Icon(Icons.directions_outlined, size: 16),
                            label: const Text('Directions'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            _showCancelDialog(context, interview, viewModel);
                          },
                          icon: const Icon(Icons.cancel_outlined, size: 16),
                          label: const Text('Cancel'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            side: const BorderSide(color: Colors.red),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                if (interview.status == 'Completed' && interview.feedback != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.green.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.feedback_outlined,
                          color: Colors.green,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            interview.feedback!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (interview.status == 'Completed')
                  Center(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showInterviewDetails(context, interview);
                      },
                      icon: const Icon(Icons.info_outline, size: 16),
                      label: const Text('View Details'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Appcolors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        side: BorderSide(color: Appcolors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: Colors.grey[600]),
          const SizedBox(width: 2),
          Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String filter) {
    String message = '';
    if (filter == 'All') {
      message = 'No interviews scheduled';
    } else if (filter == 'Upcoming') message = 'No upcoming interviews';
    else if (filter == 'Past') message = 'No past interviews';

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.interpreter_mode_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your interviews will appear here',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Browse Jobs'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final viewModel = Provider.of<InterviewViewModel>(context, listen: false);
              viewModel.loadInterviews();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _joinInterview(BuildContext context, InterviewModel interview, InterviewViewModel viewModel) {
    if (interview.meetingLink != null) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text('Join Interview'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Joining interview for ${interview.position}'),
                const SizedBox(height: 8),
                Text(
                  'Link: ${interview.meetingLink}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                if (interview.meetingPassword != null)
                  Text(
                    'Password: ${interview.meetingPassword}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Joining interview...'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Join Now'),
              ),
            ],
          );
        },
      );
    }
  }

  void _showLocation(BuildContext context, InterviewModel interview) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Interview Location'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                interview.location,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                '${interview.interviewDate} at ${interview.startTime}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Opening maps...'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Get Directions'),
            ),
          ],
        );
      },
    );
  }

  void _showCancelDialog(BuildContext context, InterviewModel interview, InterviewViewModel viewModel) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Cancel Interview'),
          content: Text(
            'Are you sure you want to cancel the interview for ${interview.position} at ${interview.companyName}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('No, Keep it'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                final success = await viewModel.cancelInterview(interview.id);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        success
                            ? 'Interview cancelled successfully'
                            : 'Failed to cancel interview',
                      ),
                      backgroundColor: success ? Colors.red : Colors.red.shade300,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Yes, Cancel'),
            ),
          ],
        );
      },
    );
  }

  void _showInterviewDetails(BuildContext context, InterviewModel interview) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Interview Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Appcolors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: Text(
                                interview.companyLogo,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Appcolors.primary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  interview.companyName,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  interview.position,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildDetailRow(Icons.calendar_today_outlined, 'Date', interview.interviewDate),
                      _buildDetailRow(Icons.access_time, 'Time', '${interview.startTime} - ${interview.endTime}'),
                      _buildDetailRow(
                        interview.isOnline ? Icons.video_call_outlined : Icons.location_on_outlined,
                        'Mode',
                        interview.isOnline ? 'Online' : 'In-Person',
                      ),
                      _buildDetailRow(Icons.location_on_outlined, 'Location', interview.location),
                      _buildDetailRow(Icons.person_outline, 'Interviewer', interview.interviewerName),
                      _buildDetailRow(Icons.work_outline, 'Role', interview.interviewerRole),
                      _buildDetailRow(Icons.interpreter_mode_outlined, 'Type', interview.type),
                      _buildDetailRow(Icons.info_outline, 'Status', interview.status),
                      if (interview.feedback != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.green.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Feedback',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                interview.feedback!,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Appcolors.primary),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Scheduled':
        return Colors.blue;
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      case 'Rescheduled':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'technical':
        return Icons.code_outlined;
      case 'hr':
        return Icons.people_outline;
      case 'final':
        return Icons.star_outline;
      case 'online':
        return Icons.video_call_outlined;
      default:
        return Icons.interpreter_mode_outlined;
    }
  }
}