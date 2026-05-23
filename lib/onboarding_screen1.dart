// screens/onboarding_screen1.dart
import 'package:flutter/material.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kBeige = Color(0xFFC8A484);

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kBeige, kBeige], // Solid beige background
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Main Content
              Column(
                children: [
                  const SizedBox(height: 60),

                  // Coffee Image
                  Expanded(
                    child: Image.network(
                      'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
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
                        Icons.local_cafe_outlined,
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
                      'Sip the Extraordinary',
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
                      'Discover hand-crafted coffee made with passion and the finest beans from around the world.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: kDarkBrown.withOpacity(0.8),
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),

                  // Page Indicator Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _dot(isActive: true),
                      _dot(isActive: false),
                      _dot(isActive: false),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Next Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/onboarding2'),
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
                          'Next',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),
                ],
              ),

              // Skip Button (Top Right)
              Positioned(
                top: 40,
                right: 20,
                child: TextButton(
                  onPressed: () {
                    // Skip onboarding → go to login or landing
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: kDarkBrown,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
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