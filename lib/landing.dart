// screens/landing.dart
import 'package:flutter/material.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFC8A484), Color(0xFFC8A484)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Coffee Logo
              Icon(
                Icons.local_cafe,
                size: 200,
                color: Color(0xFF6D4C41),
              ),
              const SizedBox(height: 30),
              // Heading
              const Text(
                'Choose Your Order Type',
                style: TextStyle(
                  fontSize: 28,
                  fontFamily: 'LogoFont',
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6D4C41),
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(2.0, 2.0),
                      blurRadius: 4.0,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              // Subheading
              const Text(
                'Select your preferred way to enjoy your coffee',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF6D4C41),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Buttons with equal width
              SizedBox(
                width: 200, // Fixed width for all buttons
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/pickup'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6D4C41),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: const Size(200, 50), // Ensure equal width and height
                  ),
                  child: const Text(
                    'Pickup',
                    style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 200, // Fixed width for all buttons
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/delivery'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6D4C41),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: const Size(200, 50), // Ensure equal width and height
                  ),
                  child: const Text(
                    'Delivery',
                    style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 200, // Fixed width for all buttons
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6D4C41),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: const Size(200, 50), // Ensure equal width and height
                  ),
                  child: const Text(
                    'Skip & Login',
                    style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}