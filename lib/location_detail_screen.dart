// screens/location_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class LocationDetailScreen extends StatelessWidget {
  final String name;
  final String address;
  final String hours;
  final String phone;
  final String lat;
  final String lng;

  const LocationDetailScreen({
    super.key,
    required this.name,
    required this.address,
    required this.hours,
    required this.phone,
    required this.lat,
    required this.lng,
  });

  // Static Map URL
  String get mapUrl => 'https://maps.googleapis.com/maps/api/staticmap'
      '?center=$lat,$lng'
      '&zoom=16'
      '&size=600x300'
      '&maptype=roadmap'
      '&markers=color:red%7Clabel:S%7C$lat,$lng'
      '&key=YOUR_API_KEY'; // Replace with real key

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Location Detail',
          style: TextStyle(color: kWhite, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Store Name
            Text(
              name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kDarkBrown),
            ),
            const SizedBox(height: 8),

            // Address
            _buildInfoRow(Icons.location_on, address),
            const SizedBox(height: 12),

            // Hours
            _buildInfoRow(Icons.access_time, 'Open: $hours'),
            const SizedBox(height: 12),

            // Phone
            _buildInfoRow(Icons.phone, phone),
            const SizedBox(height: 24),

            // Map Preview
            Text(
              'Location on Map',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kDarkBrown),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                mapUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 200,
                  color: kLightGray,
                  child: const Icon(Icons.map, size: 60, color: kDarkBrown),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => launchUrl(Uri.parse('tel:$phone')),
                    icon: const Icon(Icons.call, color: kWhite),
                    label: const Text('Call Store'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: kWhite,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/menu'),
                    icon: const Icon(Icons.restaurant_menu, color: kWhite),
                    label: const Text('Order Here'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkBrown,
                      foregroundColor: kWhite,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigationBar(current: 'more'),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: kDarkBrown),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 15, color: kDarkBrown.withOpacity(0.9)),
          ),
        ),
      ],
    );
  }
}

// Reused Bottom Nav
class CustomBottomNavigationBar extends StatelessWidget {
  final String current;
  const CustomBottomNavigationBar({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    const Color active = kDarkBrown;
    const Color inactive = Color(0xFFA0A0A0);

    return Container(
      decoration: const BoxDecoration(
        color: kWhite,
        border: Border(top: BorderSide(color: Colors.grey, width: 0.1)),
      ),
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home, 'Home', inactive, current == 'home', () => Navigator.pushNamed(context, '/')),
          _navItem(Icons.shopping_cart, 'Order', inactive, current == 'order', () => Navigator.pushNamed(context, '/menu')),
          _navItem(Icons.person, 'Profile', inactive, current == 'profile', () => Navigator.pushNamed(context, '/profile')),
          _navItem(Icons.card_giftcard, 'Rewards', inactive, current == 'rewards', () => Navigator.pushNamed(context, '/rewards')),
          _navItem(Icons.more_horiz, 'More', active, current == 'more', () {}),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, Color color, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: active ? FontWeight.bold : FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}