// screens/locations_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  final List<Map<String, String>> locations = const [
    {
      'name': 'Coffee Haven - Johar Town',
      'address': '123 Main Blvd, Johar Town, Lahore',
      'hours': '7 AM - 11 PM',
      'phone': '+92 300 1234567',
    },
    {
      'name': 'Coffee Haven - Gulberg',
      'address': '456 MM Alam Rd, Gulberg III, Lahore',
      'hours': '8 AM - 12 AM',
      'phone': '+92 300 9876543',
    },
    {
      'name': 'Coffee Haven - DHA',
      'address': '789 Phase 5, DHA, Lahore',
      'hours': '7 AM - 10 PM',
      'phone': '+92 300 5551234',
    },
    {
      'name': 'Coffee Haven - Clifton',
      'address': 'Block 5, Clifton, Karachi',
      'hours': '8 AM - 11 PM',
      'phone': '+92 300 1112223',
    },
    {
      'name': 'Coffee Haven - F-7',
      'address': 'F-7 Markaz, Islamabad',
      'hours': '7 AM - 10 PM',
      'phone': '+92 300 9998887',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        elevation: 0,
        title: const Text(
          'Our Locations',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: locations.length,
        itemBuilder: (context, index) {
          final loc = locations[index];
          return _buildLocationCard(
            name: loc['name']!,
            address: loc['address']!,
            hours: loc['hours']!,
            phone: loc['phone']!,
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavigationBar(current: 'more'),
    );
  }

  Widget _buildLocationCard({
    required String name,
    required String address,
    required String hours,
    required String phone,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: kLightGray,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.store, size: 36, color: kDarkBrown),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkBrown),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        address,
                        style: TextStyle(fontSize: 14, color: kDarkBrown.withOpacity(0.8)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Open Hours', style: TextStyle(color: kDarkBrown.withOpacity(0.7))),
                    Text(hours, style: TextStyle(fontWeight: FontWeight.w600, color: kDarkBrown)),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final Uri launchUri = Uri(scheme: 'tel', path: phone);
                    await launchUrl(launchUri);
                  },
                  icon: const Icon(Icons.phone, color: Colors.white),
                  label: const Text('Call'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kDarkBrown,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}