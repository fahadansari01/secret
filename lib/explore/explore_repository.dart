// ==================== REPOSITORY ====================
// repositories/explore_repository.dart



import 'explore_modale.dart';

class ExploreRepository {
  Future<List<ExploreJobPost>> getJobPosts() async {
    return _getDummyJobPosts();
  }

  Future<CompanyProfile> getCompanyProfile(String companyId) async {
    return _getDummyCompanyProfile(companyId);
  }

  Future<List<UserRating>> getCompanyRatings(String companyId) async {
    return _getDummyRatings(companyId);
  }

  Future<void> applyForJob(String jobId) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> shareJob(String jobId) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> toggleSaveJob(String jobId) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> toggleFollowCompany(String companyId) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }



  Future<void> submitRating(
      String companyId,
      double rating,
      String review,
      ) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  List<ExploreJobPost> _getDummyJobPosts() {
    return [
      ExploreJobPost(
        id: 'j1',
        companyId: 'c1',
        companyName: 'Tech Gulf Solutions',
        companyLogo: 'T',
        companyLicence: 'TGS-2024-001',
        title: 'Senior Flutter Developer',
        jobLocation: 'Dubai, UAE',
        interviewDate: '2026-07-15',
        startTime: '10:00 AM',
        endTime: '12:00 PM',
        description:
        'We are looking for an experienced Flutter Developer to join our team. You will work on building high-quality mobile applications for our clients.',
        requirements: [
          '5+ years Flutter',
          'Firebase',
          'REST API',
          'BLoC Pattern',
          'Team Management',
        ],
        salary: 'AED 12,000 - 18,000',
        jobType: 'Full Time',
        postedDate: DateTime.now().subtract(const Duration(hours: 3)),
        views: 45,
        applications: 12,
        isApplied: false,
        isSaved: false,
        imageUrl: 'https://picsum.photos/400/200?random=10',
        companyPhone: '+971 50 123 4567',
        companyEmail: 'careers@techgulf.com',
      ),
      ExploreJobPost(
        id: 'j2',
        companyId: 'c2',
        companyName: 'Saudi Engineering Co.',
        companyLogo: 'S',
        companyLicence: 'SEC-2024-045',
        title: 'Mechanical Engineer',
        jobLocation: 'Riyadh, KSA',
        interviewDate: '2026-07-18',
        startTime: '2:00 PM',
        endTime: '4:00 PM',
        description:
        'Join our engineering team for large-scale infrastructure projects across the Kingdom.',
        requirements: ['AutoCAD', 'SolidWorks', 'HVAC', '3+ years experience'],
        salary: 'SAR 10,000 - 15,000',
        jobType: 'Full Time',
        postedDate: DateTime.now().subtract(const Duration(days: 1)),
        views: 78,
        applications: 23,
        isApplied: true,
        isSaved: false,
        imageUrl: 'https://picsum.photos/400/200?random=11',
        companyPhone: '+966 50 123 4567',
        companyEmail: 'hr@saudieng.com',
      ),
      ExploreJobPost(
        id: 'j3',
        companyId: 'c3',
        companyName: 'Hamad Medical Corp',
        companyLogo: 'H',
        companyLicence: 'HMC-2024-012',
        title: 'Registered Nurse',
        jobLocation: 'Doha, Qatar',
        interviewDate: '2026-07-20',
        startTime: '9:00 AM',
        endTime: '11:00 AM',
        description:
        'Urgent hiring for Registered Nurses with ICU and emergency care experience.',
        requirements: [
          'Bachelor in Nursing',
          'ICU experience',
          'Valid license',
          '2+ years experience',
        ],
        salary: 'QAR 9,000 - 12,000',
        jobType: 'Full Time',
        postedDate: DateTime.now().subtract(const Duration(days: 2)),
        views: 156,
        applications: 45,
        isApplied: false,
        isSaved: true,
        imageUrl: 'https://picsum.photos/400/200?random=12',
        companyPhone: '+974 1234 5678',
        companyEmail: 'careers@hamad.qa',
      ),
      ExploreJobPost(
        id: 'j4',
        companyId: 'c4',
        companyName: 'Gulf Accounting LLC',
        companyLogo: 'G',
        companyLicence: 'GAL-2024-078',
        title: 'Senior Accountant',
        jobLocation: 'Abu Dhabi, UAE',
        interviewDate: '2026-07-16',
        startTime: '1:00 PM',
        endTime: '3:00 PM',
        description:
        'Looking for an experienced Senior Accountant to join our growing team.',
        requirements: [
          'CPA certified',
          'QuickBooks',
          'SAP',
          '5+ years experience',
        ],
        salary: 'AED 8,000 - 12,000',
        jobType: 'Full Time',
        postedDate: DateTime.now().subtract(const Duration(days: 3)),
        views: 34,
        applications: 8,
        isApplied: false,
        isSaved: false,
        imageUrl: null,
        companyPhone: '+971 2 123 4567',
        companyEmail: 'info@gulfaccounting.com',
      ),
      ExploreJobPost(
        id: 'j5',
        companyId: 'c5',
        companyName: 'Gulf Tech Innovations',
        companyLogo: 'G',
        companyLicence: 'GTI-2024-034',
        title: 'Full Stack Developer',
        jobLocation: 'Remote',
        interviewDate: '2026-07-22',
        startTime: '11:00 AM',
        endTime: '1:00 PM',
        description:
        'Remote Full Stack Developer position. Work from anywhere! Join our innovative team.',
        requirements: ['React', 'Node.js', 'MongoDB', 'TypeScript', 'GraphQL'],
        salary: 'AED 10,000 - 14,000',
        jobType: 'Remote',
        postedDate: DateTime.now().subtract(const Duration(days: 4)),
        views: 92,
        applications: 31,
        isApplied: false,
        isSaved: true,
        imageUrl: 'https://picsum.photos/400/200?random=13',
        companyPhone: '+971 55 123 4567',
        companyEmail: 'careers@gti.ae',
      ),
      ExploreJobPost(
        id: 'j6',
        companyId: 'c6',
        companyName: 'Dubai Construction LLC',
        companyLogo: 'D',
        companyLicence: 'DCL-2024-056',
        title: 'Project Manager',
        jobLocation: 'Dubai, UAE',
        interviewDate: '2026-07-19',
        startTime: '10:30 AM',
        endTime: '12:30 PM',
        description:
        'Project Manager needed for luxury residential projects in Dubai.',
        requirements: [
          'Project management',
          'Budgeting',
          'Team leadership',
          '8+ years experience',
        ],
        salary: 'AED 18,000 - 25,000',
        jobType: 'Full Time',
        postedDate: DateTime.now().subtract(const Duration(days: 5)),
        views: 67,
        applications: 19,
        isApplied: false,
        isSaved: false,
        imageUrl: 'https://picsum.photos/400/200?random=14',
        companyPhone: null,
        companyEmail: 'info@dubaiconstruction.com',
      ),
    ];
  }

  CompanyProfile _getDummyCompanyProfile(String companyId) {
    final profiles = {
      'c1': CompanyProfile(
        id: 'c1',
        name: 'Tech Gulf Solutions',
        logo: 'T',
        licenceNumber: 'TGS-2024-001',
        city: 'Dubai',
        state: 'UAE',
        address: 'Business Bay Tower, 15th Floor, Dubai, UAE',
        rating: 4.8,
        totalRatings: 127,
        followers: 2345,
        isFollowed: false,
        about:
        'Tech Gulf Solutions is a leading IT services company specializing in mobile app development, web solutions, and digital transformation.',
        specialties: [
          'Mobile Development',
          'Web Solutions',
          'Cloud Services',
          'AI/ML',
        ],
        establishedYear: '2018',
        website: 'www.techgulf.com',
        email: 'careers@techgulf.com',
        phone: '+971 50 123 4567',
      ),
      'c2': CompanyProfile(
        id: 'c2',
        name: 'Saudi Engineering Co.',
        logo: 'S',
        licenceNumber: 'SEC-2024-045',
        city: 'Riyadh',
        state: 'KSA',
        address: 'King Abdullah Road, Riyadh, Saudi Arabia',
        rating: 4.6,
        totalRatings: 89,
        followers: 1856,
        isFollowed: true,
        about:
        'Saudi Engineering Co. is a premier engineering firm providing construction and infrastructure services.',
        specialties: [
          'Infrastructure',
          'Construction',
          'Project Management',
          'HVAC',
        ],
        establishedYear: '2005',
        website: 'www.saudieng.com',
        email: 'hr@saudieng.com',
        phone: '+966 50 123 4567',
      ),
      'c3': CompanyProfile(
        id: 'c3',
        name: 'Hamad Medical Corp',
        logo: 'H',
        licenceNumber: 'HMC-2024-012',
        city: 'Doha',
        state: 'Qatar',
        address: 'Medical City, Building 3, Doha, Qatar',
        rating: 4.9,
        totalRatings: 203,
        followers: 4123,
        isFollowed: false,
        about:
        'Hamad Medical Corporation is the leading healthcare provider in Qatar, offering world-class medical services.',
        specialties: ['Healthcare', 'Emergency Care', 'ICU', 'Nursing'],
        establishedYear: '1979',
        website: 'www.hamad.qa',
        email: 'careers@hamad.qa',
        phone: '+974 1234 5678',
      ),
      'c4': CompanyProfile(
        id: 'c4',
        name: 'Gulf Accounting LLC',
        logo: 'G',
        licenceNumber: 'GAL-2024-078',
        city: 'Abu Dhabi',
        state: 'UAE',
        address: 'Al Maryah Island, Abu Dhabi, UAE',
        rating: 4.3,
        totalRatings: 56,
        followers: 987,
        isFollowed: false,
        about:
        'Gulf Accounting LLC provides comprehensive accounting, auditing, and financial consulting services.',
        specialties: [
          'Accounting',
          'Auditing',
          'Financial Consulting',
          'Tax Services',
        ],
        establishedYear: '2012',
        website: 'www.gulfaccounting.com',
        email: 'info@gulfaccounting.com',
        phone: '+971 2 123 4567',
      ),
      'c5': CompanyProfile(
        id: 'c5',
        name: 'Gulf Tech Innovations',
        logo: 'G',
        licenceNumber: 'GTI-2024-034',
        city: 'Remote',
        state: 'UAE',
        address: 'Dubai Internet City, Dubai, UAE',
        rating: 4.7,
        totalRatings: 94,
        followers: 2156,
        isFollowed: true,
        about:
        'Gulf Tech Innovations is a technology startup focused on AI solutions and next-generation software.',
        specialties: [
          'AI Solutions',
          'Blockchain',
          'Software Development',
          'Cloud Computing',
        ],
        establishedYear: '2020',
        website: 'www.gti.ae',
        email: 'careers@gti.ae',
        phone: '+971 55 123 4567',
      ),
      'c6': CompanyProfile(
        id: 'c6',
        name: 'Dubai Construction LLC',
        logo: 'D',
        licenceNumber: 'DCL-2024-056',
        city: 'Dubai',
        state: 'UAE',
        address: 'Dubai Marina, Dubai, UAE',
        rating: 4.5,
        totalRatings: 78,
        followers: 1567,
        isFollowed: false,
        about:
        'Dubai Construction LLC is a leading construction company specializing in luxury residential projects.',
        specialties: [
          'Luxury Residential',
          'Commercial Projects',
          'Project Management',
        ],
        establishedYear: '2008',
        website: 'www.dubaiconstruction.com',
        email: 'info@dubaiconstruction.com',
        phone: '+971 4 123 4567',
      ),
    };
    return profiles[companyId] ?? profiles['c1']!;
  }

  List<UserRating> _getDummyRatings(String companyId) {
    return [
      UserRating(
        userId: 'u1',
        userName: 'Ahmed Khan',
        userImage: 'A',
        rating: 5.0,
        review:
        'Excellent company! Very professional team. The work culture is amazing.',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
      ),
      UserRating(
        userId: 'u2',
        userName: 'Priya Sharma',
        userImage: 'P',
        rating: 4.5,
        review: 'Good opportunities for career growth. Supportive management.',
        timestamp: DateTime.now().subtract(const Duration(days: 5)),
      ),
      UserRating(
        userId: 'u3',
        userName: 'Mohammed Ali',
        userImage: 'M',
        rating: 5.0,
        review:
        'Great experience working here. The team is friendly and supportive.',
        timestamp: DateTime.now().subtract(const Duration(days: 7)),
      ),
      UserRating(
        userId: 'u4',
        userName: 'Sneha Patel',
        userImage: 'S',
        rating: 4.0,
        review:
        'Good company with decent benefits. Some processes could be improved.',
        timestamp: DateTime.now().subtract(const Duration(days: 10)),
      ),
      UserRating(
        userId: 'u5',
        userName: 'Rahul Singh',
        userImage: 'R',
        rating: 4.8,
        review:
        'Amazing workplace! Highly recommend to anyone looking for growth.',
        timestamp: DateTime.now().subtract(const Duration(days: 12)),
      ),
    ];
  }
}