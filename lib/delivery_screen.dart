// screens/delivery_screen.dart
import 'package:flutter/material.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final inputWidth = constraints.maxWidth - 60; // Account for horizontal padding (30 + 30)
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Cart Logo
                    Icon(
                      Icons.shopping_cart,
                      size: 200,
                      color: Color(0xFF6D4C41),
                    ),
                    const SizedBox(height: 40),
                    // Heading
                    const Text(
                      'Delivery Details',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'LogoFont',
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
                    const SizedBox(height: 10),
                    // Subheading
                    const Text(
                      'Please enter your delivery address',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6D4C41),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    // Address Input Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        width: inputWidth,
                        child: TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'Enter your address',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                          ),
                          keyboardType: TextInputType.streetAddress,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    // Buttons with equal width to address input
                    SizedBox(
                      width: inputWidth,
                      child: ElevatedButton(
                        onPressed: () {
                          // Placeholder for confirming address
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Address confirmed for delivery!')),
                          );
                          Navigator.pushNamed(context, '/login'); // Navigate to Login
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6D4C41),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          minimumSize: const Size(double.infinity, 50), // Ensure height consistency
                        ),
                        child: const Text(
                          'Confirm Address',
                          style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: inputWidth,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6D4C41),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          minimumSize: const Size(double.infinity, 50), // Ensure height consistency
                        ),
                        child: const Text(
                          'Back',
                          style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}