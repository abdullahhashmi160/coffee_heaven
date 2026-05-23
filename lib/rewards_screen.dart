// screens/rewards_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kBeige = Color(0xFFC8A484);

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBeige,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        title: const Text(
          'My Rewards',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Points Card
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [kDarkBrown, kDarkBrown.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.card_giftcard, size: 80, color: kBeige),
                  const SizedBox(height: 20),
                  const Text(
                    '500 Points',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'You\'re a Gold Member!',
                    style: TextStyle(fontSize: 20, color: kBeige),
                  ),
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    value: 0.7,
                    backgroundColor: Colors.white24,
                    color: kBeige,
                    minHeight: 10,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '300 points to Platinum',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Available Rewards
            _buildSectionTitle('Available Rewards'),
            _buildRewardCard(
              title: 'Free Latte',
              points: '200 points',
              onTap: () => _showRedeemDialog(context, 'Free Latte', 200),
            ),
            _buildRewardCard(
              title: '20% Off Next Order',
              points: '150 points',
              onTap: () => _showRedeemDialog(context, '20% Off', 150),
            ),
            _buildRewardCard(
              title: 'Free Pastry',
              points: '100 points',
              onTap: () => _showRedeemDialog(context, 'Free Pastry', 100),
            ),

            const SizedBox(height: 20),

            // Refer a Friend
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Icon(Icons.share, size: 40, color: kDarkBrown),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Refer a Friend', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkBrown)),
                        Text('Both get 100 points!', style: TextStyle(color: kDarkBrown.withOpacity(0.8))),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/referral'),
                    style: ElevatedButton.styleFrom(backgroundColor: kDarkBrown),
                    child: const Text('Share', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigationBar(current: 'rewards'),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kDarkBrown),
        ),
      ),
    );
  }

  Widget _buildRewardCard({required String title, required String points, required VoidCallback onTap}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: Icon(Icons.card_giftcard, size: 50, color: kDarkBrown),
        title: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text(points, style: TextStyle(fontSize: 16, color: kDarkBrown)),
        trailing: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(backgroundColor: kDarkBrown),
          child: const Text('Redeem', style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  void _showRedeemDialog(BuildContext context, String reward, int points) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Redeem $reward?'),
        content: Text('This will use $points points.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$reward redeemed! Enjoy!')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: kDarkBrown),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}