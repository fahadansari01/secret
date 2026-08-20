// ==================== REPOSITORY ====================
// repositories/application_repository.dart

import 'application_modal.dart';


class ApplicationRepository {
  Future<List<ApplicationModel>> getApplications() async {
    // TODO: Replace with actual API call
    return _getDummyApplications();
  }

  Future<ApplicationModel> getApplicationDetails(String id) async {
    // TODO: Replace with actual API call
    final all = _getDummyApplications();
    return all.firstWhere((app) => app.id == id);
  }

  Future<void> updateApplicationStatus(String id, String status) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> withdrawApplication(String id) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 500));
  }

  List<ApplicationModel> _getDummyApplications() {
    return [
      ApplicationModel(
        id: '1',
        companyName: 'Tech Gulf Solutions',
        companyLogo: 'T',
        position: 'Senior Flutter Developer',
        location: 'Dubai, UAE',
        appliedDate: '2 days ago',
        status: 'Shortlisted',
        jobType: 'Full Time',
        salary: 'AED 12,000 - 15,000',
        experience: '5+ years',
        skills: ['Flutter', 'Firebase', 'Dart', 'REST API', 'BLoC'],
        applicationNote: 'Strong experience in mobile app development.',
        activities: [
          ApplicationActivity(
            id: 'a1',
            type: 'Shortlisted',
            title: 'Application Shortlisted',
            description: 'Your application has been shortlisted for the next round.',
            timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          ),
          ApplicationActivity(
            id: 'a2',
            type: 'Reviewed',
            title: 'Application Reviewed',
            description: 'Your application has been reviewed by the hiring team.',
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
          ),
          ApplicationActivity(
            id: 'a3',
            type: 'Applied',
            title: 'Application Submitted',
            description: 'You successfully applied for Senior Flutter Developer.',
            timestamp: DateTime.now().subtract(const Duration(days: 2)),
          ),
        ],
      ),
      ApplicationModel(
        id: '2',
        companyName: 'Saudi Engineering Co.',
        companyLogo: 'S',
        position: 'Mechanical Engineer',
        location: 'Riyadh, KSA',
        appliedDate: '5 days ago',
        status: 'Under Review',
        jobType: 'Full Time',
        salary: 'SAR 10,000 - 12,000',
        experience: '3-5 years',
        skills: ['AutoCAD', 'SolidWorks', 'HVAC', 'Project Management'],
        applicationNote: 'Experience in construction projects.',
        activities: [
          ApplicationActivity(
            id: 'b1',
            type: 'Reviewed',
            title: 'Application Under Review',
            description: 'Your application is currently under review by the hiring team.',
            timestamp: DateTime.now().subtract(const Duration(hours: 5)),
          ),
          ApplicationActivity(
            id: 'b2',
            type: 'Applied',
            title: 'Application Submitted',
            description: 'You successfully applied for Mechanical Engineer.',
            timestamp: DateTime.now().subtract(const Duration(days: 5)),
          ),
        ],
      ),
      ApplicationModel(
        id: '3',
        companyName: 'Hamad Medical Corp',
        companyLogo: 'H',
        position: 'Registered Nurse',
        location: 'Doha, Qatar',
        appliedDate: '1 week ago',
        status: 'Interview Scheduled',
        jobType: 'Full Time',
        salary: 'QAR 9,000 - 11,000',
        experience: '2-4 years',
        skills: ['Patient Care', 'Emergency', 'ICU', 'Vital Signs'],
        applicationNote: 'Excellent communication skills.',
        activities: [
          ApplicationActivity(
            id: 'c1',
            type: 'Interview',
            title: 'Interview Scheduled',
            description: 'Your interview is scheduled for July 12th at 2:00 PM.',
            timestamp: DateTime.now().subtract(const Duration (hours: 10)),
            metadata: {'date': '2026-07-12', 'time': '2:00 PM', 'location': 'Online'},
          ),
          ApplicationActivity(
              id: 'c2',
              type: 'Shortlisted',
              title: 'Shortlisted for Interview',
              description: 'Your profile has been shortlisted for an interview.',
              timestamp: DateTime.now().subtract(const Duration(days: 3))),

          ApplicationActivity(
            id: 'c3',
            type: 'Applied',
            title: 'Application Submitted',
            description: 'You successfully applied for Registered Nurse.',
            timestamp: DateTime.now().subtract(const Duration( days: 7)),
          ),
        ],
      ),
      ApplicationModel(
        id: '4',
        companyName: 'Gulf Accounting LLC',
        companyLogo: 'G',
        position: 'Senior Accountant',
        location: 'Dubai, UAE',
        appliedDate: '2 weeks ago',
        status: 'Rejected',
        jobType: 'Full Time',
        salary: 'AED 8,000 - 10,000',
        experience: '5+ years',
        skills: ['QuickBooks', 'SAP', 'Financial Analysis', 'Auditing'],
        applicationNote: 'CPA certified.',
        activities: [
          ApplicationActivity(
            id: 'd1',
            type: 'Rejected',
            title: 'Application Rejected',
            description: 'We appreciate your interest, but we have decided to proceed with other candidates.',
            timestamp: DateTime.now().subtract(const Duration( days: 1)),
          ),
          ApplicationActivity(
            id: 'd2',
            type: 'Reviewed',
            title: 'Application Under Review',
            description: 'Your application has been reviewed.',
            timestamp: DateTime.now().subtract(const Duration( days: 5)),
          ),
          ApplicationActivity(
            id: 'd3',
            type: 'Applied',
            title: 'Application Submitted',
            description: 'You successfully applied for Senior Accountant.',
            timestamp: DateTime.now().subtract(const Duration(days: 14)),
          ),
        ],
      ),
      ApplicationModel(
        id: '5',
        companyName: 'Dubai Construction LLC',
        companyLogo: 'D',
        position: 'Project Manager',
        location: 'Abu Dhabi, UAE',
        appliedDate: '3 days ago',
        status: 'Accepted',
        jobType: 'Full Time',
        salary: 'AED 18,000 - 22,000',
        experience: '8+ years',
        skills: ['Project Planning', 'Budgeting', 'Team Management', 'MS Project'],
        applicationNote: 'Experience in managing large-scale projects.',
        activities: [
          ApplicationActivity(
            id: 'e1',
            type: 'Accepted',
            title: 'Offer Accepted!',
            description: 'Congratulations! Your application has been accepted.',
            timestamp: DateTime.now().subtract(const Duration(hours: 6)),
          ),
          ApplicationActivity(
            id: 'e2',
            type: 'Interview',
            title: 'Final Interview Completed',
            description: 'You completed the final interview with the CEO.',
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
          ),
          ApplicationActivity(
            id: 'e3',
            type: 'Shortlisted',
            title: 'Application Shortlisted',
            description: 'Your application has been shortlisted for the final round.',
            timestamp: DateTime.now().subtract(const Duration(days: 2)),
          ),
          ApplicationActivity(
            id: 'e4',
            type: 'Applied',
            title: 'Application Submitted',
            description: 'You successfully applied for Project Manager.',
            timestamp: DateTime.now().subtract(const Duration(days: 3)),
          ),
        ],
      ),
      ApplicationModel(
        id: '6',
        companyName: 'Gulf Tech Innovations',
        companyLogo: 'G',
        position: 'Full Stack Developer',
        location: 'Remote',
        appliedDate: '4 days ago',
        status: 'Under Review',
        jobType: 'Remote',
        salary: 'AED 10,000 - 14,000',
        experience: '3+ years',
        skills: ['React', 'Node.js', 'MongoDB', 'TypeScript', 'GraphQL'],
        applicationNote: 'Available to join immediately.',
        activities: [
          ApplicationActivity(
            id: 'f1',
            type: 'Reviewed',
            title: 'Application Under Review',
            description: 'Your application is being reviewed by the technical team.',
            timestamp: DateTime.now().subtract(const Duration(hours: 3)),
          ),
          ApplicationActivity(
            id: 'f2',
            type: 'Applied',
            title: 'Application Submitted',
            description: 'You successfully applied for Full Stack Developer.',
            timestamp: DateTime.now().subtract(const Duration(days: 4)),
          ),
        ],
      ),
    ];
  }
}