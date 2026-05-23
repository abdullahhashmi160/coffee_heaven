// screens/onboarding_screen3.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kBeige = Color(0xFFC8A484);

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  Future<void> _completeOnboarding(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstLaunch', false); // Never show onboarding again

    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/login'); // Or '/landing' if you have it
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kBeige, kBeige],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),

              // Rewards Image
              Expanded(
                child: Image.network(
                  'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        color: kDarkBrown,
                        strokeWidth: 3,
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.card_giftcard_outlined,
                    size: 200,
                    color: kDarkBrown.withOpacity(0.7),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  'Earn Rewards on Every Purchase',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: kDarkBrown,
                    height: 1.3,
                    shadows: const [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(2, 2),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Subtitle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  'Join our loyalty program and collect points with every sip. Redeem for free drinks, exclusive offers, and more!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: kDarkBrown.withOpacity(0.8),
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // Page Indicator Dots (Screen 3 active)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _dot(isActive: false),
                  _dot(isActive: false),
                  _dot(isActive: true),
                ],
              ),

              const SizedBox(height: 40),

              // Get Started Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () => _completeOnboarding(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkBrown,
                      foregroundColor: Colors.white,
                      elevation: 8,
                      shadowColor: Colors.black45,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot({required bool isActive}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      width: isActive ? 24 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive ? kDarkBrown : kDarkBrown.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}