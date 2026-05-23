import 'package:flutter/material.dart';

// --- CONTACT US SCREEN WIDGET ---
class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  String? _selectedSubject;
  String? _selectedOutlet;
  bool _agreedToTerms = false;
  bool _receiveMarketing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thank you for your message! We will get back to you soon.')),
      );
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _messageController.clear();
      setState(() {
        _selectedSubject = null;
        _selectedOutlet = null;
        _agreedToTerms = false;
        _receiveMarketing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D4C41),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Contact Us',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Center-align the header section
          children: <Widget>[
            // --- Header Section ---
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, // Center-align "Coffee Haven" and "Get In Touch With Us"
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    'Get In Touch With Us',
                    style: TextStyle(
                      color: Color(0xFF6D4C41),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Thank you for reaching out to us! Let us know how we can help. If you have specific feedback on an experience at our locations, please fill in our feedback form here',
                    style: TextStyle(
                      color: darkBrownWithOpacity70, // Use the defined constant
                      fontSize: 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            // --- Form Fields Container ---
            Container(
              padding: const EdgeInsets.all(16.0),
              constraints: BoxConstraints(minHeight: screenHeight * 0.75),
              decoration: const BoxDecoration(
                color: Colors.white, // Changed to white background
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- 1. Subject Dropdown ---
                    const FieldTitle(title: 'What would you like to contact us about? '),
                    CustomDropdownField(
                      value: _selectedSubject,
                      hintText: 'Complaint',
                      items: const ['Complaint', 'Feedback ', 'Query '],
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedSubject = newValue;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    // --- 3. Name Input ---
                    const FieldTitle(title: 'Name *'),
                    CustomTextField(
                      controller: _nameController,
                      hintText: 'Enter name',
                    ),
                    const SizedBox(height: 20),
                    // --- 4. Email Input ---
                    const FieldTitle(title: 'Email *'),
                    CustomTextField(
                      controller: _emailController,
                      hintText: 'Enter email',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),
                    // --- 5. Phone Number Input ---
                    const FieldTitle(title: 'Phone number'),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Text(
                            '+92',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF6D4C41),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: CustomTextField(
                            controller: _phoneController,
                            hintText: 'Phone number',
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // --- 6. Message Input ---
                    const FieldTitle(title: 'How may we help you out today?'),
                    CustomTextField(
                      controller: _messageController,
                      hintText: 'Enter here',
                      maxLines: 5,
                    ),
                    const SizedBox(height: 20),
                    // --- 7. Terms and Conditions Checkbox ---
                    CustomCheckboxRow(
                      value: _agreedToTerms,
                      onChanged: (bool? newValue) {
                        setState(() {
                          _agreedToTerms = newValue ?? false;
                        });
                      },
                      text: 'By checking this box, you agree to the following ',
                      linkText: 'Terms and Conditions',
                    ),
                    // --- 8. Marketing Checkbox ---
                    CustomCheckboxRow(
                      value: _receiveMarketing,
                      onChanged: (bool? newValue) {
                        setState(() {
                          _receiveMarketing = newValue ?? false;
                        });
                      },
                      text: "I'd like to receive information about offers, discounts and other marketing communications from Coffee Haven",
                    ),
                    const SizedBox(height: 30),
                    // --- 9. Submit Button ---
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: _agreedToTerms ? _submitForm : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 4,
                        ),
                        child: Text(
                          'Submit',
                          style: TextStyle(
                            color: const Color(0xFF6D4C41),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigationBar(),
    );
  }
}

// --- REUSABLE WIDGETS ---
const Color darkBrownWithOpacity = Color(0xFF6D4C41); // Define constant without opacity
const Color darkBrownWithOpacity70 = Color.fromRGBO(109, 76, 65, 0.7); // Define with opacity

class FieldTitle extends StatelessWidget {
  final String title;
  const FieldTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF6D4C41), // Changed to dark brown
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        textDirection: TextDirection.ltr,
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final TextInputType keyboardType;
  final int? maxLines;

  const CustomTextField({
    this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), // Shadow below the field
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xFF6D4C41)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          border: InputBorder.none, // Remove all borders
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        style: const TextStyle(color: Color(0xFF6D4C41)),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          if (keyboardType == TextInputType.emailAddress &&
              !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
    );
  }
}

class CustomDropdownField extends StatelessWidget {
  final String? value;
  final String hintText;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const CustomDropdownField({
    required this.value,
    required this.hintText,
    required this.items,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(hintText, style: const TextStyle(color: Color(0xFF6D4C41))),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6D4C41)),
          style: const TextStyle(color: Color(0xFF6D4C41), fontSize: 16),
          items: items.map<DropdownMenuItem<String>>((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class CustomCheckboxRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String text;
  final String? linkText;

  const CustomCheckboxRow({
    required this.value,
    required this.onChanged,
    required this.text,
    this.linkText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 24,
            width: 24,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.white,
              checkColor: const Color(0xFF6D4C41),
              side: const BorderSide(color: Color(0xFF6D4C41), width: 2), // Changed to dark brown
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  color: Color(0xFF6D4C41), // Changed to dark brown
                  fontSize: 14,
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: text),
                  if (linkText != null)
                    TextSpan(
                      text: linkText,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        color: Color(0xFF6D4C41), // Changed to dark brown
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- CUSTOM BOTTOM NAVIGATION BAR ---
class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBrown = Color(0xFF6D4C41);
    const Color inactiveGray = Color(0xFFA0A0A0);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey, width: 0.1)),
      ),
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          NavBarItem(icon: Icons.home, label: 'Home', color: inactiveGray),
          NavBarItem(icon: Icons.shopping_cart, label: 'Order', color: inactiveGray),
          NavBarItem(icon: Icons.person, label: 'Profile', color: inactiveGray),
          NavBarItem(icon: Icons.card_giftcard, label: 'Rewards', color: inactiveGray),
          NavBarItem(icon: Icons.more_horiz, label: 'More', color: primaryBrown), // Highlighted item
        ],
      ),
    );
  }
}

class NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const NavBarItem({
    required this.icon,
    required this.label,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        print('$label tapped');
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

// --- APPLICATION STARTUP WIDGET (For testing) ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact Us Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
      ),
      home: const ContactUsScreen(),
    );
  }
}