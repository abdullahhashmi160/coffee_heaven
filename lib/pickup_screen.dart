// screens/pickup_screen.dart
import 'package:flutter/material.dart';

class PickupScreen extends StatefulWidget {
  const PickupScreen({super.key});

  @override
  State<PickupScreen> createState() => _PickupScreenState();
}

class _PickupScreenState extends State<PickupScreen> {
  String? _selectedCity;
  String? _selectedBranch;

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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Icon(
                  Icons.local_cafe,
                  size: 200,
                  color: Color(0xFF6D4C41),
                ),
                const SizedBox(height: 40),
                // Heading
                const Text(
                  'Pickup Selection',
                  style: TextStyle(
                    fontFamily: 'LogoFont',
                    fontSize: 28,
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
                const SizedBox(height: 10),
                // Description
                const Text(
                  'Which outlet would you like to pickup from?',
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF6D4C41),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                // City Dropdown
                SizedBox(
                  width: double.infinity,
                  child: DropdownButton<String>(
                    value: _selectedCity,
                    hint: const Text('Select City'),
                    items: <String>['Sahiwal', ].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedCity = newValue;
                      });
                    },
                    isExpanded: true, // Ensures the dropdown fills the width
                    style: const TextStyle(color: Colors.black87),
                    dropdownColor: Colors.white,
                    underline: Container(
                      height: 2,
                      color: Color(0xFF6D4C41),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Branch Dropdown
                SizedBox(
                  width: double.infinity,
                  child: DropdownButton<String>(
                    value: _selectedBranch,
                    hint: const Text('Select Branch'),
                    items: <String>['Coffee Shop - Sahiwal', ].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedBranch = newValue;
                      });
                    },
                    isExpanded: true, // Ensures the dropdown fills the width
                    style: const TextStyle(color: Colors.black87),
                    dropdownColor: Colors.white,
                    underline: Container(
                      height: 2,
                      color: Color(0xFF6D4C41),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                // Confirm Location Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_selectedCity != null && _selectedBranch != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Location confirmed: $_selectedCity - $_selectedBranch')),
                        );
                        Navigator.pushNamed(context, '/login'); // Navigate to Login
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please select both city and branch')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6D4C41),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Confirm Location',
                      style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Back Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6D4C41),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Back',
                      style: TextStyle(fontSize: 15, color: Color(0xFFC8A484)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}