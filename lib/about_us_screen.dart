// screens/about_us_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  // Team Members
  final List<Map<String, String>> team = const [
    {'name': 'Ahmed Khan', 'role': 'Founder & CEO', 'image': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Sara Ali', 'role': 'Head Barista', 'image': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Omar Farooq', 'role': 'Operations Lead', 'image': 'https://i.pravatar.cc/150?img=8'},
  ];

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
          'About Us',
          style: TextStyle(color: kWhite, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),

            // Title
            const Text(
              'Welcome to Coffee Haven',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: kDarkBrown),
            ),
            const SizedBox(height: 12),

            // Story
            _buildSection(
              title: 'Our Story',
              content: 'Founded in 2020 in the heart of Lahore, Coffee Haven began as a small passion project '
                  'to bring authentic, hand-crafted coffee to Pakistan. From our first store in Johar Town, '
                  'we’ve grown to 5 locations across Lahore, Karachi, and Islamabad — all while staying true '
                  'to our promise: *the best cup, every time.*',
            ),
            const SizedBox(height: 20),

            // Mission
            _buildSection(
              title: 'Our Mission',
              content: 'To create warm, welcoming spaces where every sip tells a story. '
                  'We source premium beans from local and international roasters, train our baristas with care, '
                  'and serve with a smile — because coffee is more than a drink, it’s a moment.',
            ),
            const SizedBox(height: 20),

            // Values
            _buildSection(
              title: 'Our Values',
              content: '• **Quality First** – Only the finest beans\n'
                  '• **Community** – Supporting local farmers\n'
                  '• **Sustainability** – Eco-friendly packaging\n'
                  '• **Hospitality** – Every guest feels at home',
            ),
            const SizedBox(height: 28),

            // Our Team
            const Text(
              'Meet Our Team',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kDarkBrown),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              itemCount: team.length,
              itemBuilder: (context, index) {
                final member = team[index];
                return _buildTeamMember(
                  name: member['name']!,
                  role: member['role']!,
                  image: member['image']!,
                );
              },
            ),
            const SizedBox(height: 28),

            // Follow Us
            const Text(
              'Follow Us',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkBrown),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _socialIcon(Icons.facebook, 'https://facebook.com/coffeehavenpk'),
                const SizedBox(width: 20),
                _socialIcon(Icons.coffee, 'https://instagram.com/coffeehavenpk'),
                const SizedBox(width: 20),
                _socialIcon(Icons.coffee, 'https://tiktok.com/@coffeehavenpk'),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigationBar(current: 'more'),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkBrown),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: TextStyle(fontSize: 15, height: 1.6, color: kDarkBrown.withOpacity(0.9)),
        ),
      ],
    );
  }

  Widget _buildTeamMember({required String name, required String role, required String image}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundImage: NetworkImage(image),
          backgroundColor: kLightGray,
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: kDarkBrown),
          textAlign: TextAlign.center,
        ),
        Text(
          role,
          style: TextStyle(fontSize: 12, color: kDarkBrown.withOpacity(0.7)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _socialIcon(IconData icon, String url) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url)),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kLightGray,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: kShadow, blurRadius: 6, offset: const Offset(0, 3))],
        ),
        child: Icon(icon, size: 28, color: kDarkBrown),
      ),
    );
  }
}

// Reused Bottom Navigation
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