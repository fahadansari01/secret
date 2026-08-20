
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:secret/profile_screen/profile/profile_model.dart';
import 'package:secret/profile_screen/profile/profile_view_modal.dart';

import '../../app_setting/help_support/help_support_screen.dart';
import '../../app_setting/setting_screen.dart';
import '../../notification/notification_screen.dart';
import '../../utility/app_fonts.dart';
import '../../utility/color_list.dart';
import '../my_aplication_job_applay/application_screen_jobaplay.dart';
import '../my_interview/my_interview_screen.dart';
import '../saved_jobs/saved_jobs_screen.dart';
import '../visa_check/visa_check_screen.dart';




// ==================== SCREENS ====================
// screens/profile_screen.dart


class ProfileScreen extends StatelessWidget {
  final String? userId; // If null, show own profile

  const ProfileScreen({super.key, this.userId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = ProfileViewModel();
        if (userId != null) {
          viewModel.loadOtherProfile(userId!);
        } else {
          viewModel.loadProfile();
        }
        return viewModel;
      },
      child: const _ProfileScreenContent(),
    );
  }
}

class _ProfileScreenContent extends StatefulWidget {
  const _ProfileScreenContent();

  @override
  State<_ProfileScreenContent> createState() => _ProfileScreenContentState();
}

class _ProfileScreenContentState extends State<_ProfileScreenContent> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _aboutController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _tradeController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _nationalityController = TextEditingController();
  final TextEditingController _languagesController = TextEditingController();
  final TextEditingController _educationController = TextEditingController();
  final TextEditingController _currentCompanyController = TextEditingController();
  final TextEditingController _previousCompanyController = TextEditingController();
  final TextEditingController _linkedinController = TextEditingController();
  final TextEditingController _githubController = TextEditingController();
  final TextEditingController _portfolioController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    _locationController.dispose();
    _tradeController.dispose();
    _experienceController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    _nationalityController.dispose();
    _languagesController.dispose();
    _educationController.dispose();
    _currentCompanyController.dispose();
    _previousCompanyController.dispose();
    _linkedinController.dispose();
    _githubController.dispose();
    _portfolioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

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

  Widget _buildHeader(BuildContext context, ProfileViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              viewModel.isViewingOtherProfile
                  ? viewModel.userProfile?.name ?? "Profile"
                  : 'My Profile',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: AppFonts.Logo_Font,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          if (!viewModel.isViewingOtherProfile)
            GestureDetector(
              onTap: () {
                if (viewModel.userProfile != null) {
                  if (viewModel.isEditing) {
                    final updatedProfile = viewModel.userProfile!.copyWith(
                      name: _nameController.text.isNotEmpty ? _nameController
                          .text : viewModel.userProfile!.name,
                      about: _aboutController.text.isNotEmpty ? _aboutController
                          .text : viewModel.userProfile!.about,
                      location: _locationController.text.isNotEmpty
                          ? _locationController.text
                          : viewModel.userProfile!.location,
                      trade: _tradeController.text.isNotEmpty ? _tradeController
                          .text : viewModel.userProfile!.trade,
                      experience: _experienceController.text.isNotEmpty
                          ? _experienceController.text
                          : viewModel.userProfile!.experience,
                      dateOfBirth: _dobController.text.isNotEmpty
                          ? _dobController.text
                          : viewModel.userProfile!.dateOfBirth,
                      gender: _genderController.text.isNotEmpty
                          ? _genderController.text
                          : viewModel.userProfile!.gender,
                      nationality: _nationalityController.text.isNotEmpty
                          ? _nationalityController.text
                          : viewModel.userProfile!.nationality,
                      languages: _languagesController.text.isNotEmpty
                          ? _languagesController.text
                          : viewModel.userProfile!.languages,
                      education: _educationController.text.isNotEmpty
                          ? _educationController.text
                          : viewModel.userProfile!.education,
                      currentCompany: _currentCompanyController.text.isNotEmpty
                          ? _currentCompanyController.text
                          : viewModel.userProfile!.currentCompany,
                      previousCompany: _previousCompanyController.text
                          .isNotEmpty
                          ? _previousCompanyController.text
                          : viewModel.userProfile!.previousCompany,
                      linkedinUrl: _linkedinController.text.isNotEmpty
                          ? _linkedinController.text
                          : viewModel.userProfile!.linkedinUrl,
                      githubUrl: _githubController.text.isNotEmpty
                          ? _githubController.text
                          : viewModel.userProfile!.githubUrl,
                      portfolioUrl: _portfolioController.text.isNotEmpty
                          ? _portfolioController.text
                          : viewModel.userProfile!.portfolioUrl,
                    );
                    viewModel.updateProfile(updatedProfile);
                  } else {
                    viewModel.toggleEditMode();
                    _populateControllers(viewModel.userProfile!);
                  }
                }
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  viewModel.isEditing ? Icons.save_outlined : Icons
                      .edit_outlined,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          if (viewModel.isViewingOtherProfile)
            const SizedBox(width: 40),
        ],
      ),
    );
  }

  void _populateControllers(UserProfile profile) {
    _nameController.text = profile.name;
    _aboutController.text = profile.about;
    _locationController.text = profile.location;
    _tradeController.text = profile.trade;
    _experienceController.text = profile.experience;
    _dobController.text = profile.dateOfBirth;
    _genderController.text = profile.gender;
    _nationalityController.text = profile.nationality;
    _languagesController.text = profile.languages;
    _educationController.text = profile.education;
    _currentCompanyController.text = profile.currentCompany;
    _previousCompanyController.text = profile.previousCompany;
    _linkedinController.text = profile.linkedinUrl;
    _githubController.text = profile.githubUrl;
    _portfolioController.text = profile.portfolioUrl;
  }

  Widget _buildContent(ProfileViewModel viewModel) {
    if (viewModel.isLoading && viewModel.userProfile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (viewModel.error != null) {
      return _buildErrorState(viewModel.error!);
    }

    if (viewModel.userProfile == null) {
      return _buildEmptyState();
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildProfileHeader(viewModel),
          const SizedBox(height: 24),
          _buildStats(viewModel),
          const SizedBox(height: 24),
          _buildAboutSection(viewModel),
          const SizedBox(height: 24),
          _buildSkillsSection(viewModel),
          const SizedBox(height: 24),
          _buildBioDataSection(viewModel),
          const SizedBox(height: 24),
          _buildCVSection(viewModel),
          const SizedBox(height: 24),
          if (!viewModel.isViewingOtherProfile) _buildMenuItems(viewModel),
          if (!viewModel.isViewingOtherProfile) const SizedBox(height: 20),
          if (!viewModel.isViewingOtherProfile) _buildLogoutButton(viewModel),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(ProfileViewModel viewModel) {
    final profile = viewModel.userProfile!;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Appcolors.primary, Appcolors.secondary],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    profile.profileImage,
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              if (profile.isVerified)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          if (!viewModel.isEditing)
            Text(
              profile.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (viewModel.isEditing)
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
              ),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          const SizedBox(height: 4),

          if (!viewModel.isEditing)
            Text(
              profile.trade,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          if (viewModel.isEditing)
            TextField(
              controller: _tradeController,
              decoration: InputDecoration(
                labelText: 'Trade/Profession',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
              ),
            ),
          const SizedBox(height: 4),

          if (!viewModel.isEditing)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: Colors.grey[500],
                ),
                const SizedBox(width: 4),
                Text(
                  profile.location,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          if (viewModel.isEditing)
            TextField(
              controller: _locationController,
              decoration: InputDecoration(
                labelText: 'Location',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
              ),
            ),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFollowStat('${profile.followers}', 'Followers'),
              _buildFollowDivider(),
              _buildFollowStat('${profile.following}', 'Following'),
              _buildFollowDivider(),
              _buildFollowStat('${profile.posts}', 'Posts'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFollowStat(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[500],
          ),
        ),
      ],
    );
  }

  Widget _buildFollowDivider() {
    return Container(
      width: 1,
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.grey[300],
    );
  }

  Widget _buildStats(ProfileViewModel viewModel) {
    final profile = viewModel.userProfile!;

    return Row(
      children: [
        _buildStatCard(
          '${profile.applicationsCount}',
          'Applications',
          Icons.work_outline,
          Colors.blue,
        ),
        _buildStatCard(
          '${profile.savedJobsCount}',
          'Saved Jobs',
          Icons.bookmark_outline,
          Colors.purple,
        ),
        _buildStatCard(
          '${profile.rating}',
          'Rating',
          Icons.star_outline,
          Colors.amber,
        ),
      ],
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon,
      Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection(ProfileViewModel viewModel) {
    final profile = viewModel.userProfile!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          if (!viewModel.isEditing)
            Text(
              profile.about,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
          if (viewModel.isEditing)
            TextField(
              controller: _aboutController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'About you',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
              ),
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 14,
                color: Colors.grey[400],
              ),
              const SizedBox(width: 4),
              Text(
                'Joined ${_getJoinedDate(profile.joinedDate)}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection(ProfileViewModel viewModel) {
    final profile = viewModel.userProfile!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Skills',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              if (viewModel.isEditing)
                GestureDetector(
                  onTap: () => _showAddSkillDialog(context, viewModel),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Appcolors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: profile.skills.map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Appcolors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Appcolors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skill,
                      style: TextStyle(
                        fontSize: 13,
                        color: Appcolors.primary,
                      ),
                    ),
                    if (viewModel.isEditing) ...[
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => _removeSkill(viewModel, skill),
                        child: const Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }).toList(),
          ),
          if (profile.skills.isEmpty)
            Text(
              'No skills added yet',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[400],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBioDataSection(ProfileViewModel viewModel) {
    final profile = viewModel.userProfile!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Biodata',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          _buildBioRow(
              Icons.cake_outlined, 'Date of Birth', profile.dateOfBirth,
              _dobController, viewModel.isEditing),
          _buildBioRow(
              Icons.person_outline, 'Gender', profile.gender, _genderController,
              viewModel.isEditing),
          _buildBioRow(Icons.flag_outlined, 'Nationality', profile.nationality,
              _nationalityController, viewModel.isEditing),
          _buildBioRow(Icons.language_outlined, 'Languages', profile.languages,
              _languagesController, viewModel.isEditing),
          _buildBioRow(Icons.school_outlined, 'Education', profile.education,
              _educationController, viewModel.isEditing),
          _buildBioRow(Icons.business_outlined, 'Current Company',
              profile.currentCompany, _currentCompanyController,
              viewModel.isEditing),
          _buildBioRow(Icons.work_history_outlined, 'Previous Company',
              profile.previousCompany, _previousCompanyController,
              viewModel.isEditing),
          _buildBioRow(Icons.link_outlined, 'LinkedIn', profile.linkedinUrl,
              _linkedinController, viewModel.isEditing),
          _buildBioRow(Icons.code_outlined, 'GitHub', profile.githubUrl,
              _githubController, viewModel.isEditing),
          _buildBioRow(Icons.web_outlined, 'Portfolio', profile.portfolioUrl,
              _portfolioController, viewModel.isEditing),
        ],
      ),
    );
  }

  Widget _buildBioRow(IconData icon, String label, String value,
      TextEditingController controller, bool isEditing) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Appcolors.primary),
          const SizedBox(width: 8),
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: isEditing
                ? TextField(
              controller: controller,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Enter $label',
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                ),
              ),
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[800],
              ),
            )
                : Text(
              value.isEmpty ? 'Not specified' : value,
              style: TextStyle(
                fontSize: 13,
                color: value.isEmpty ? Colors.grey[400] : Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCVSection(ProfileViewModel viewModel) {
    final profile = viewModel.userProfile!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    color: Appcolors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'CV / Resume',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              if (!viewModel.isViewingOtherProfile)
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => _uploadCV(context, viewModel),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Appcolors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Upload',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    if (profile.cvUrl.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _confirmDeleteCV(context, viewModel),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Delete',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (profile.cvUrl.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.picture_as_pdf,
                    color: Colors.red,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.cvFileName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          'Uploaded successfully',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.green[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _viewCV(profile.cvUrl),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'View',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ] else
            ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Center(
                  child: Text(
                    viewModel.isViewingOtherProfile
                        ? 'No CV uploaded'
                        : 'Upload your CV to get noticed by employers',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[400],
                    ),
                  ),
                ),
              ),
            ],
          if (viewModel.isUploadingCV) ...[
            const SizedBox(height: 8),
            const LinearProgressIndicator(),
            const SizedBox(height: 4),
            const Text(
              'Uploading CV...',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMenuItems(ProfileViewModel viewModel) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: viewModel.menuItems.map((item) {
          return _buildMenuItem(item, viewModel);
        }).toList(),
      ),
    );
  }

  Widget _buildMenuItem(ProfileMenuItem item, ProfileViewModel viewModel) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _navigateToScreen(context, item.route),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(item.icon, color: Appcolors.primary, size: 22),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (item.badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    item.badge!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right,
                color: Colors.grey,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(ProfileViewModel viewModel) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => _showLogoutDialog(context, viewModel),
        icon: const Icon(Icons.logout_outlined),
        label: const Text('Logout'),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.red,
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: Colors.red),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_outline, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No Profile Data',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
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
          Icon(Icons.error_outline, size: 80, color: Colors.grey[400]),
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
              final viewModel = Provider.of<ProfileViewModel>(
                  context, listen: false);
              viewModel.loadProfile();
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

  void _showAddSkillDialog(BuildContext context, ProfileViewModel viewModel) {
    final TextEditingController skillController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Add Skill'),
          content: TextField(
            controller: skillController,
            decoration: InputDecoration(
              hintText: 'Enter skill name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (skillController.text.isNotEmpty) {
                  final updatedSkills = List<String>.from(
                      viewModel.userProfile!.skills)
                    ..add(skillController.text);
                  _updateSkills(viewModel, updatedSkills);
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _removeSkill(ProfileViewModel viewModel, String skill) {
    final updatedSkills = List<String>.from(viewModel.userProfile!.skills)
      ..remove(skill);
    _updateSkills(viewModel, updatedSkills);
  }

  void _updateSkills(ProfileViewModel viewModel, List<String> skills) {
    if (viewModel.userProfile != null) {
      final updatedProfile = viewModel.userProfile!.copyWith(skills: skills);
      viewModel.updateProfile(updatedProfile);
    }
  }

  // ==================== UPDATED CV UPLOAD METHODS ====================

  Future<void> _uploadCV(
      BuildContext context,
      ProfileViewModel viewModel,
      ) async {

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Upload CV',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Upload your CV as an image or enter a link',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCVOption(
                    context,
                    icon: Icons.upload_file,
                    label: 'File',
                    color: Colors.orange,
                    onTap: () async {
                      Navigator.pop(context);
                      await _pickCVFile(viewModel);
                    },
                  ),

                  _buildCVOption(
                    context,
                    icon: Icons.photo_library_outlined,
                    label: 'Gallery',
                    color: Colors.blue,
                    onTap: () async {
                      Navigator.pop(context);
                      await _pickImageFromGallery(viewModel);
                    },
                  ),
                  _buildCVOption(
                    context,
                    icon: Icons.camera_alt_outlined,
                    label: 'Camera',
                    color: Colors.green,
                    onTap: () async {
                      Navigator.pop(context);
                      await _pickImageFromCamera(viewModel);
                    },
                  ),
                  _buildCVOption(
                    context,
                    icon: Icons.link_outlined,
                    label: 'Add Link',
                    color: Colors.purple,
                    onTap: () {
                      Navigator.pop(context);
                      _showAddCVLinkDialog(context, viewModel);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }


  Future<void> _pickCVFile(ProfileViewModel viewModel) async {
    try {
      const XTypeGroup typeGroup = XTypeGroup(
        label: 'Documents',
        extensions: ['pdf', 'doc', 'docx'],
        mimeTypes: [
          'application/pdf',
          'application/msword',
          'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        ],
        uniformTypeIdentifiers: [
          'com.adobe.pdf',
          'com.microsoft.word.doc',
          'org.openxmlformats.wordprocessingml.document',
        ],
      );

      final XFile? pickedFile = await openFile(
        acceptedTypeGroups: [typeGroup],
      );

      if (pickedFile == null) return;

      final XFile file = XFile(pickedFile.path);

      await viewModel.uploadCV(file);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("CV uploaded successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
    }
  }


  Widget _buildCVOption(BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 32,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImageFromGallery(ProfileViewModel viewModel) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 2000,
        maxHeight: 2000,
        imageQuality: 80,
      );

      if (image != null) {
        final XFile file = XFile(image.path);
        await viewModel.uploadCV(file);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('CV uploaded successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error uploading CV: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _pickImageFromCamera(ProfileViewModel viewModel) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 2000,
        maxHeight: 2000,
        imageQuality: 80,
      );

      if (image != null) {
        final XFile file = XFile(image.path);
        await viewModel.uploadCV(file);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('CV uploaded successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error uploading CV: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showAddCVLinkDialog(BuildContext context, ProfileViewModel viewModel) {
    final TextEditingController urlController = TextEditingController();
    final TextEditingController nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Add CV Link'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'CV File Name',
                  hintText: 'my_cv.pdf',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: urlController,
                decoration: InputDecoration(
                  labelText: 'CV URL',
                  hintText: 'https://example.com/my_cv.pdf',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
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
                if (urlController.text.isNotEmpty) {
                  _updateCVManually(
                      viewModel, urlController.text, nameController.text);
                  Navigator.pop(context);
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('CV link added successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add Link'),
            ),
          ],
        );
      },
    );
  }

  void _updateCVManually(ProfileViewModel viewModel, String url, String name) {
    if (viewModel.userProfile != null) {
      final updatedProfile = viewModel.userProfile!.copyWith(
        cvUrl: url,
        cvFileName: name.isEmpty ? 'CV Document' : name,
      );
      viewModel.updateProfile(updatedProfile);
    }
  }

  void _confirmDeleteCV(BuildContext context, ProfileViewModel viewModel) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Delete CV'),
          content: const Text('Are you sure you want to delete your CV?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                viewModel.deleteCV();
                Navigator.pop(context);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('CV deleted successfully'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void _viewCV(String cvUrl) {
    // Using url_launcher to open CV
    // You can also use a PDF viewer
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening CV: $cvUrl'),
        backgroundColor: Colors.blue,
      ),
    );
  }
}

// ... rest of the code remains



void _showLogoutDialog(BuildContext context, ProfileViewModel viewModel) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              viewModel.logout();
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      );
    },
  );
}

void _navigateToScreen(BuildContext context, String route) {
  switch (route) {
    case '/applications':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const Aplay_Application_Screen(),
        ),
      );
      break;

    case '/saved_jobs':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const SavedJobsScreen(),
        ),
      );
      break;

    case '/interviews':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const MyInterviewsScreen(),
        ),
      );
      break;

    case '/cv_builder':
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => ResumeDashboard(
    //       viewModel: CvViewModel(
    //         repository: CvRepository(
    //           baseUrl: "https://your-api-url.com/",
    //         ),
    //       ),
    //     )
    //   ),
    // );
      break;



    case '/notifications':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const NotificationScreen(),
        ),
      );
      break;

    case '/visa-check':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const VisaCheckScreen(),
        ),
      );
      break;

    case '/settings':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
        ),
      );
      break;


    case '/help&support':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const HelpSupportScreen(),
        ),
      );
      break;




    default:
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Screen not found: $route")),
      );
  }
}

String _getJoinedDate(DateTime dateTime) {
  final difference = DateTime.now().difference(dateTime);
  if (difference.inDays < 30) {
    return '${difference.inDays} days ago';
  } else if (difference.inDays < 365) {
    final months = (difference.inDays / 30).floor();
    return '$months months ago';
  } else {
    final years = (difference.inDays / 365).floor();
    return '$years years ago';
  }
}
