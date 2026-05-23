// screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        title: const Text(
          'My Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Profile Picture
            CircleAvatar(
              radius: 70,
              backgroundColor: kLightGray,
              backgroundImage: user?.photoURL != null
                  ? NetworkImage(user!.photoURL!)
                  : const AssetImage('assets/default_profile.png') as ImageProvider,
              child: user?.photoURL == null
                  ? Icon(Icons.person, size: 70, color: kDarkBrown.withOpacity(0.6))
                  : null,
            ),

            const SizedBox(height: 20),

            // Name
            Text(
              user?.displayName ?? 'Guest User',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: kDarkBrown,
              ),
            ),

            const SizedBox(height: 8),

            // Email
            Text(
              user?.email ?? 'Not logged in',
              style: TextStyle(
                fontSize: 16,
                color: kDarkBrown.withOpacity(0.8),
              ),
            ),

            const SizedBox(height: 40),

            // Profile Options
            _buildProfileOption(
              icon: Icons.edit_outlined,
              title: 'Edit Profile',
              onTap: () => Navigator.pushNamed(context, '/edit_profile'),
            ),
            _buildProfileOption(
              icon: Icons.history,
              title: 'Order History',
              onTap: () => Navigator.pushNamed(context, '/order_history'),
            ),
            _buildProfileOption(
              icon: Icons.card_giftcard,
              title: 'My Rewards',
              subtitle: '500 points',
              onTap: () => Navigator.pushNamed(context, '/rewards'),
            ),
            _buildProfileOption(
              icon: Icons.location_on_outlined,
              title: 'Saved Locations',
              onTap: () => Navigator.pushNamed(context, '/locations'),
            ),
            _buildProfileOption(
              icon: Icons.payment,
              title: 'Payment Methods',
              onTap: () => Navigator.pushNamed(context, '/payment_methods'),
            ),
            _buildProfileOption(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),

            const SizedBox(height: 40),

            // Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                          (route) => false,
                    );
                  }
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
      // Bottom Nav with Cart Badge
      bottomNavigationBar: const CustomBottomNavigationBar(current: 'profile'),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      leading: Icon(icon, size: 28, color: kDarkBrown),
      title: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      subtitle: subtitle != null
          ? Text(
        subtitle,
        style: TextStyle(color: kDarkBrown.withOpacity(0.7)),
      )
          : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}