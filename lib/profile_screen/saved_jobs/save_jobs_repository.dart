

import 'package:secret/profile_screen/saved_jobs/saved_jobs_model.dart';

class SavedJobsRepository {
  Future<List<SavedJob>> getSavedJobs() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    return _getDummySavedJobs();
  }

  Future<void> removeSavedJob(String jobId) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> clearAllSavedJobs() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  List<SavedJob> _getDummySavedJobs() {
    return [
      SavedJob(
        id: 's1',
        companyId: 'c1',
        companyName: 'Tech Gulf Solutions',
        companyLogo: 'T',
        companyLicence: 'TGS-2024-001',
        title: 'Senior Flutter Developer',
        jobLocation: 'Dubai, UAE',
        interviewDate: '2026-07-25',
        startTime: '10:00 AM',
        endTime: '12:00 PM',
        description: 'We are looking for an experienced Flutter Developer to join our team. You will work on building high-quality mobile applications.',
        requirements: ['5+ years Flutter', 'Firebase', 'REST API', 'BLoC Pattern'],
        salary: 'AED 12,000 - 18,000',
        jobType: 'Full Time',
        savedDate: DateTime.now().subtract(const Duration(days: 2)),
        postedDate: DateTime.now().subtract(const Duration(days: 5)),
        views: 45,
        applications: 12,
        imageUrl: 'https://picsum.photos/400/200?random=10',
        companyPhone: '+971 50 123 4567',
        companyEmail: 'careers@techgulf.com',
      ),
      SavedJob(
        id: 's2',
        companyId: 'c3',
        companyName: 'Hamad Medical Corp',
        companyLogo: 'H',
        companyLicence: 'HMC-2024-012',
        title: 'Registered Nurse',
        jobLocation: 'Doha, Qatar',
        interviewDate: '2026-07-28',
        startTime: '9:00 AM',
        endTime: '11:00 AM',
        description: 'Urgent hiring for Registered Nurses with ICU and emergency care experience. Great benefits and career growth opportunities.',
        requirements: ['Bachelor in Nursing', 'ICU experience', 'Valid license', '2+ years experience'],
        salary: 'QAR 9,000 - 12,000',
        jobType: 'Full Time',
        savedDate: DateTime.now().subtract(const Duration(days: 1)),
        postedDate: DateTime.now().subtract(const Duration(days: 3)),
        views: 156,
        applications: 45,
        imageUrl: 'https://picsum.photos/400/200?random=12',
        companyPhone: '+974 1234 5678',
        companyEmail: 'careers@hamad.qa',
      ),
      SavedJob(
        id: 's3',
        companyId: 'c5',
        companyName: 'Gulf Tech Innovations',
        companyLogo: 'G',
        companyLicence: 'GTI-2024-034',
        title: 'Full Stack Developer',
        jobLocation: 'Remote',
        interviewDate: '2026-07-30',
        startTime: '11:00 AM',
        endTime: '1:00 PM',
        description: 'Remote Full Stack Developer position. Work from anywhere! Join our innovative team building next-gen applications.',
        requirements: ['React', 'Node.js', 'MongoDB', 'TypeScript', 'GraphQL'],
        salary: 'AED 10,000 - 14,000',
        jobType: 'Remote',
        savedDate: DateTime.now().subtract(const Duration(hours: 5)),
        postedDate: DateTime.now().subtract(const Duration(days: 2)),
        views: 92,
        applications: 31,
        imageUrl: 'https://picsum.photos/400/200?random=13',
        companyPhone: '+971 55 123 4567',
        companyEmail: 'careers@gti.ae',
      ),
      SavedJob(
        id: 's4',
        companyId: 'c2',
        companyName: 'Saudi Engineering Co.',
        companyLogo: 'S',
        companyLicence: 'SEC-2024-045',
        title: 'Mechanical Engineer',
        jobLocation: 'Riyadh, KSA',
        interviewDate: '2026-07-22',
        startTime: '2:00 PM',
        endTime: '4:00 PM',
        description: 'Join our engineering team for large-scale infrastructure projects across the Kingdom.',
        requirements: ['AutoCAD', 'SolidWorks', 'HVAC', '3+ years experience'],
        salary: 'SAR 10,000 - 15,000',
        jobType: 'Full Time',
        savedDate: DateTime.now().subtract(const Duration(days: 7)),
        postedDate: DateTime.now().subtract(const Duration(days: 10)),
        views: 78,
        applications: 23,
        imageUrl: 'https://picsum.photos/400/200?random=11',
        companyPhone: '+966 50 123 4567',
        companyEmail: 'hr@saudieng.com',
      ),
      SavedJob(
        id: 's5',
        companyId: 'c4',
        companyName: 'Gulf Accounting LLC',
        companyLogo: 'G',
        companyLicence: 'GAL-2024-078',
        title: 'Senior Accountant',
        jobLocation: 'Abu Dhabi, UAE',
        interviewDate: '2026-07-20',
        startTime: '1:00 PM',
        endTime: '3:00 PM',
        description: 'Looking for an experienced Senior Accountant to join our growing team in Abu Dhabi.',
        requirements: ['CPA certified', 'QuickBooks', 'SAP', '5+ years experience'],
        salary: 'AED 8,000 - 12,000',
        jobType: 'Full Time',
        savedDate: DateTime.now().subtract(const Duration(days: 3)),
        postedDate: DateTime.now().subtract(const Duration(days: 7)),
        views: 34,
        applications: 8,
        imageUrl: null,
        companyPhone: '+971 2 123 4567',
        companyEmail: 'info@gulfaccounting.com',
      ),
    ];
  }
}