// ==================== REPOSITORY ====================
// repositories/interview_repository.dart

import '../../../home/interview/today_interview/today_interview_modal.dart';


class InterviewRepository {
  Future<List<InterviewModel>> getTodayInterviews() async {
    // TODO: Replace with actual API call
    // final response = await http.get(
    //   Uri.parse('https://api.example.com/interviews/today')
    // );
    // return (response.data as List)
    //     .map((json) => InterviewModel.fromJson(json))
    //     .toList();

    // Using dummy data for now
    return _getDummyInterviews();
  }

  Future<List<InterviewModel>> getUpcomingInterviews() async {
    // TODO: Replace with actual API call
    return _getDummyUpcomingInterviews();
  }

  Future<InterviewModel> getInterviewDetails(String id) async {
    // TODO: Replace with actual API call
    // final response = await http.get(
    //   Uri.parse('https://api.example.com/interviews/$id')
    // );
    // return InterviewModel.fromJson(response.data);

    // Using dummy data for now
    final all = _getDummyInterviews();
    return all.firstWhere((i) => i.id == id);
  }

  Future<void> updateInterviewStatus(String id, String status) async {
    // TODO: Replace with actual API call
    // await http.patch(
    //   Uri.parse('https://api.example.com/interviews/$id/status'),
    //   body: {'status': status}
    // );
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> cancelInterview(String id, String reason) async {
    // TODO: Replace with actual API call
    // await http.post(
    //   Uri.parse('https://api.example.com/interviews/$id/cancel'),
    //   body: {'reason': reason}
    // );
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> rescheduleInterview(String id, Map<String, dynamic> newSchedule) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  List<InterviewModel> _getDummyInterviews() {
    return [
      InterviewModel(
        id: '1',
        companyName: 'Tech Gulf Solutions',
        companyLogo: 'T',
        position: 'Senior Developer',
        location: 'Online (Zoom)',
        time: '2:00 PM',
        date: 'Today',
        nan: 'Scheduled,Scheduled,Scheduled',
        interviewerName: 'Mr. Rajesh Kumar',
        interviewerRole: 'Technical Lead',
        interviewType: 'Technical',
        status: 'Scheduled',
        isOnline: true,
        meetingLink: 'https://zoom.us/join/123456',
        meetingPassword: '789012',
        additionalInfo: {
          'Duration': '45 minutes',
          'Technical Stack': 'Flutter, Firebase',
          'Interview Round': 'Round 3',
        },
        notes: 'Prepare for Dart and Flutter questions',
      ),
      InterviewModel(
        id: '2',
        companyName: 'Gulf Accounting LLC',
        companyLogo: 'G',
        position: 'Senior Accountant',
        location: 'Dubai Office - Business Bay',
        time: '4:30 PM',
        date: 'Today',
        nan: 'Scheduled,Scheduled,Scheduled',
        interviewerName: 'Ms. Fatima Al-Mansoori',
        interviewerRole: 'Finance Director',
        interviewType: 'Final',
        status: 'Scheduled',
        isOnline: false,
        address: 'Business Bay Tower, 15th Floor, Dubai',
        phoneNumber: '+971 50 123 4567',
        additionalInfo: {
          'Duration': '1 hour',
          'Interview Round': 'Final Round',
          'Bring Documents': 'CV, Certificates, ID',
        },
        notes: 'Be prepared for scenario-based questions',
      ),
      InterviewModel(
        id: '3',
        companyName: 'Saudi Engineering Co.',
        companyLogo: 'S',
        position: 'Mechanical Engineer',
        location: 'Online (Teams)',
        time: '10:00 AM',
        date: 'Today',
        nan: 'Scheduled,Scheduled,Scheduled',
        interviewerName: 'Dr. Abdullah Al-Saud',
        interviewerRole: 'Engineering Director',
        interviewType: 'Technical',
        status: 'In Progress',
        isOnline: true,
        meetingLink: 'https://teams.microsoft.com/join/789012',
        meetingPassword: '345678',
        additionalInfo: {
          'Duration': '1.5 hours',
          'Specialty': 'HVAC Systems',
          'Interview Round': 'Round 2',
        },
        notes: 'Focus on project experience',
      ),
      InterviewModel(
        id: '4',
        companyName: 'Hamad Medical Corp',
        companyLogo: 'H',
        position: 'Nurse Manager',
        location: 'Doha Office - Medical City',
        time: '11:30 AM',
        date: 'Today',
        nan: 'Scheduled,Scheduled,Scheduled',
        interviewerName: 'Ms. Sarah Johnson',
        interviewerRole: 'Head of Nursing',
        interviewType: 'HR',
        status: 'Completed',
        isOnline: false,
        address: 'Medical City, Building 3, Doha',
        phoneNumber: '+974 1234 5678',
        additionalInfo: {
          'Duration': '45 minutes',
          'Interview Round': 'HR Round',
          'Result': 'Positive - Next round scheduled',
        },
        notes: 'Good communication skills',
      ),
    ];
  }

  List<InterviewModel> _getDummyUpcomingInterviews() {
    return [
      InterviewModel(
        id: '5',
        companyName: 'Gulf Tech Innovations',
        companyLogo: 'G',
        position: 'Full Stack Developer',
        location: 'Online (Google Meet)',
        time: '10:00 AM',
        nan: 'Scheduled,Scheduled,Scheduled',
        date: 'Tomorrow',
        interviewerName: 'Mr. Ahmad Hassan',
        interviewerRole: 'CTO',
        interviewType: 'Technical',
        status: 'Scheduled',
        isOnline: true,
        meetingLink: 'https://meet.google.com/abc-def-ghi',
        meetingPassword: '123456',
        additionalInfo: {
          'Duration': '1 hour',
          'Stack': 'React, Node.js, MongoDB',
          'Interview Round': 'Round 1',
        },
        notes: 'Review React and Node.js concepts',
      ),
      InterviewModel(
        id: '6',
        companyName: 'Dubai Construction LLC',
        companyLogo: 'D',
        position: 'Project Manager',
        location: 'Dubai Office - Downtown',
        time: '2:00 PM',
        date: 'Tomorrow',
        interviewerName: 'Mr. Mohammed Al-Maktoum',
        interviewerRole: 'CEO',
        interviewType: 'Final',
        status: 'Scheduled',
        nan: 'Scheduled,Scheduled,Scheduled',
        isOnline: false,
        address: 'Downtown Dubai, Building 5',
        phoneNumber: '+971 50 987 6543',
        additionalInfo: {
          'Duration': '1.5 hours',
          'Interview Round': 'Final Round',
          'Presentation': 'Project Management Approach',
        },
        notes: 'Prepare presentation on PM methodology',
      ),
    ];
  }
}