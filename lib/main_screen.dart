// screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/cart_provider.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '/home_screen.dart';
import '/cart_screen.dart';
import '/profile_screen.dart';
import '/rewards_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    HomeScreen(),           // 0: Home
    CartScreen(),           // 1: Cart
    ProfileScreen(),        // 2: Profile
    RewardsScreen(),        // 3: Rewards
    SizedBox(),             // 4: More (handled by modal)
  ];

  static const List<String> _screenTitles = [
    'Home',
    'Cart',
    'Profile',
    'Rewards',
    'More',
  ];

  void _onItemTapped(int index) {
    if (index == 4) {
      _showMoreOptions();
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 50,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 30),

            // More Options
            _moreTile(
              icon: Icons.location_on_outlined,
              title: 'Our Locations',
              onTap: () => _navigateAndClose('/locations'),
            ),
            _moreTile(
              icon: Icons.contact_mail_outlined,
              title: 'Contact Us',
              onTap: () => _navigateAndClose('/contact_us'),
            ),
            _moreTile(
              icon: Icons.info_outline,
              title: 'About Us',
              onTap: () => _navigateAndClose('/about_us'),
            ),
            _moreTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              onTap: () => _navigateAndClose('/privacy_policy'),
            ),
            _moreTile(
              icon: Icons.description_outlined,
              title: 'Terms & Conditions',
              onTap: () => _navigateAndClose('/terms_conditions'),
            ),
            _moreTile(
              icon: Icons.question_answer_outlined,
              title: 'FAQs',
              onTap: () => _navigateAndClose('/faq'),
            ),
            _moreTile(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () => _navigateAndClose('/help_support'),
            ),

            const Divider(height: 40, thickness: 1),

            // Logout
            _moreTile(
              icon: Icons.logout,
              title: 'Logout',
              color: Colors.red,
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                }
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _navigateAndClose(String route) {
    Navigator.pop(context);
    Navigator.pushNamed(context, route);
  }

  Widget _moreTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? const Color(0xFF6D4C41), size: 28),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w500,
          color: color ?? const Color(0xFF6D4C41),
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey[600]),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D4C41),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          _screenTitles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        actions: [
          // Optional: Add search icon here later
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // showSearch(context: context, delegate: SearchScreen());
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        current: _screenTitles[_selectedIndex].toLowerCase(),
      ),
    );
  }
}