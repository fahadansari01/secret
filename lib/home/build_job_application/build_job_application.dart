import 'package:flutter/material.dart';

import '../../utility/color_list.dart';
import '../home_screen.dart';



class BuildJobApplications extends StatefulWidget{
  const BuildJobApplications({super.key});

  @override
  State<BuildJobApplications> createState() => _BuildJobApplicationsState();
}

class _BuildJobApplicationsState extends State<BuildJobApplications> {

  final List<JobApplicationData> applications = [
    JobApplicationData(
      company: 'Tech Gulf Solutions',
      position: 'Senior Developer',
      location: 'Dubai, UAE',
      status: 'Shortlisted',
      statusColor: Colors.blue,
      appliedDate: '2 days ago',
    ),
    JobApplicationData(
      company: 'Saudi Engineering Co.',
      position: 'Mechanical Engineer',
      location: 'Riyadh, KSA',
      status: 'In Review',
      statusColor: Colors.orange,
      appliedDate: '5 days ago',
    ),
    JobApplicationData(
      company: 'Hamad Medical Corp',
      position: 'Nurse Manager',
      location: 'Doha, Qatar',
      status: 'Rejected',
      statusColor: Colors.red,
      appliedDate: '1 week ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: applications.length,
      itemBuilder: (context, index) {
        final app = applications[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Appcolors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.business_center,
                  color: Appcolors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.position,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      app.company,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      app.location,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: app.statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: app.statusColor.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      app.status,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: app.statusColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    app.appliedDate,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

