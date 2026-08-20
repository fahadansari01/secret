import 'package:flutter/material.dart';

import '../home_screen.dart';

class HiringCompanies extends StatefulWidget{
  const HiringCompanies({super.key});

  @override
  State<HiringCompanies> createState() => _HiringCompaniesState();
}

class _HiringCompaniesState extends State<HiringCompanies> {

  final List<HiringCompany> hiringCompanies = [
    HiringCompany(
      name: 'Saudi Aramco',
      logo: '🛢️',
      industry: 'Oil & Gas',
      location: 'Saudi Arabia',
      positions: 45,
      color: const Color(0xFF1B5E20),
    ),
    HiringCompany(
      name: 'Emirates Group',
      logo: '✈️',
      industry: 'Aviation',
      location: 'UAE',
      positions: 32,
      color: const Color(0xFFB71C1C),
    ),
    HiringCompany(
      name: 'Qatar Energy',
      logo: '⚡',
      industry: 'Energy',
      location: 'Qatar',
      positions: 28,
      color: const Color(0xFF7B1FA2),
    ),
    HiringCompany(
      name: 'Emaar Properties',
      logo: '🏗️',
      industry: 'Real Estate',
      location: 'UAE',
      positions: 19,
      color: const Color(0xFFE65100),
    ),
    HiringCompany(
      name: 'Almarai',
      logo: '🥛',
      industry: 'Food & Beverage',
      location: 'Saudi Arabia',
      positions: 15,
      color: const Color(0xFF2E7D32),
    ),
    HiringCompany(
      name: 'Gulf Bank',
      logo: '🏦',
      industry: 'Banking',
      location: 'Kuwait',
      positions: 22,
      color: const Color(0xFF0D47A1),
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.business_center_outlined,
                  color: Color(0xFF077D38),
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Hiring Companies',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'View All',
                style: TextStyle(
                  color: Color(0xFF077D38),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hiringCompanies.length,
            itemBuilder: (context, index) {
              final company = hiringCompanies[index];
              return Container(
                width: 140,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey[200]!,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: company.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          company.logo,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      company.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${company.positions} openings',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 12,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 2),
                        Text(
                          company.location,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[500],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}