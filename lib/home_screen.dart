// screens/home_screen.dart
import 'package:flutter/material.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> promotions = const [
    {
      'title': '20% Off Lattes',
      'subtitle': 'Use code LATTE20 at checkout'
    },
    {
      'title': 'Buy One Get One Free',
      'subtitle': 'On all croissants today only'
    },
    {
      'title': 'Free Delivery',
      'subtitle': 'On orders above Rs. 1000'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 100), // Bottom padding for nav bar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner
            _buildHeroBanner(),

            const SizedBox(height: 30),

            // Promotions
            _buildSectionTitle('Today\'s Offers'),
            _buildPromotionsCarousel(),

            const SizedBox(height: 30),

            // Quick Access
            _buildSectionTitle('Quick Access'),
            _buildQuickAccessGrid(context),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          // Background Image
          SizedBox(
            height: 380,
            width: double.infinity,
            child: Image.network(
              'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80',
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                return progress == null ? child : Container(color: kLightGray);
              },
              errorBuilder: (_, __, ___) => Container(
                color: kLightGray,
                child: const Icon(Icons.local_cafe, size: 100, color: kDarkBrown),
              ),
            ),
          ),

          // Gradient Overlay
          Container(
            height: 380,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  kDarkBrown.withOpacity(0.9),
                ],
                stops: const [0.4, 1.0],
              ),
            ),
          ),

          // Text Content
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning!',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black45,
                        offset: const Offset(2, 2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your favorite coffee is waiting',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: kDarkBrown,
      ),
    );
  }

  Widget _buildPromotionsCarousel() {
    return SizedBox(
      height: 160,
      child: PageView.builder(
        padEnds: false,
        itemCount: promotions.length,
        itemBuilder: (context, index) {
          final promo = promotions[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: kShadow,
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  promo['title']!,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kDarkBrown,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  promo['subtitle']!,
                  style: TextStyle(
                    fontSize: 15,
                    color: kDarkBrown.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickAccessGrid(BuildContext context) {
    final List<Map<String, Object>> actions = [
      {'icon': Icons.restaurant_menu, 'label': 'Menu', 'route': '/menu'},
      {'icon': Icons.location_on, 'label': 'Locations', 'route': '/locations'},
      {'icon': Icons.card_giftcard, 'label': 'Rewards', 'route': '/rewards'},
      {'icon': Icons.contact_support, 'label': 'Contact Us', 'route': '/contact_us'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.4,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return _buildActionCard(
          icon: action['icon'] as IconData,
          label: action['label'] as String,
          onTap: () => Navigator.pushNamed(context, action['route'] as String),
        );
      },
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: kShadow,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: kDarkBrown),
            const SizedBox(height: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: kDarkBrown,
              ),
            ),
          ],
        ),
      ),
    );
  }
}