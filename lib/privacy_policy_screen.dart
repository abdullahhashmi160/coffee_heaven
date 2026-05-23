import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: const Color(0xFF6D4C41),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const Text(
                  'TIM HORTONSⓇ Privacy Policy describes the information we collect and how it is used and shared. This policy applies to any information collected about you by Tim Hortons when you do any of the following (collectively, the "Services"): (i) visit a Tim Hortons store, or (ii) use in the GCC website, mobile or tablet application, digital in-restaurant kiosk, or other online service This summary provides the highlights of our policy.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Information We Collect',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'We gather information from you in two primary ways: through data you voluntarily provide and through data collected automatically as you use our Site. When you engage with us—for instance, by subscribing to a newsletter, filling out a contact form, or creating an account—you provide us with personal information. This can include Contact Information like your name, email address, and phone number, as well as Account Credentials such as your username and a hashed password. If you make a purchase, we also collect Transaction Information related to that sale, though sensitive payment processing details are typically handled by secure third-party processors. Finally, any time you communicate with us, such as through customer support, we retain that communication.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),

                const SizedBox(height: 10),
                const Text(
                  'The second type of data is collected automatically when you visit our Site. We record Log Data, which includes your Internet Protocol (IP) address, your browser type, the date and time of your request, and other details about how you interacted with the Site. We also collect Usage Information—data detailing the pages you view, the links you click, and the time you spend on various sections of the Site. To facilitate this, we use Cookies and Tracking Technologies, which are small data files placed on your device. These technologies help us recognize you and enhance your overall experience. You have the ability to manage or reject the use of these cookies through your browser settings.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'How We Use Your Information',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'The information we collect serves several crucial business functions. Fundamentally, we use it to provide and maintain the quality and functionality of our Services. It enables us to communicate with you effectively, whether that means responding to your specific requests, providing necessary customer support, or sending out information related to transactions, like confirmations or invoices. Internally, we utilize the data to monitor and analyze usage trends, which allows us to constantly improve the Site and our Services, ensuring they remain relevant and useful. We also rely on this information to personalize your experience on the Site, to process transactions securely, to detect and prevent fraudulent or illegal activities, and, in accordance with your explicit preferences, to send you relevant marketing and promotional communications.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Sharing Your Information and Your Choices',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'We want to be clear that we do not sell your personal information. We may, however, share it with certain Service Providers—third-party vendors and consultants who perform essential services on our behalf, such as website hosting, payment processing, or data analysis. We may also be required to disclose your information to comply with any legal obligations, such as a court order or applicable law, or to protect the rights, property, and safety of [Your Company Name], our users, or the public. In the event of a potential business transition, such as a merger or acquisition, your information may be involved in the transfer. Finally, we will always share your information if you provide your explicit consent or direction to do so.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'You retain certain choices and rights regarding your personal data. You can easily opt-out of marketing communications by following the unsubscribe instructions included in those emails; however, you will still receive non-promotional communications about your account or our ongoing business relationship. Depending on your location, you may also have the right to access, correct, or request the deletion of your personal data, which you can do by contacting us directly. As mentioned, you also have control over cookie preferences through your web browser settings.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Data Security and Policy Changes',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'We implement reasonable security measures intended to protect the information we collect from theft, misuse, and unauthorized access or disclosure. Despite our efforts, no electronic transmission or storage system can be guaranteed 100% secure, and we cannot ensure the absolute security of your data. Furthermore, our Site is not intended for use by children under the age of 13, and we do not knowingly collect their personal information. Should we become aware that we have collected data from a child under 13, we will take immediate steps to delete it. We reserve the right to modify this Privacy Policy periodically. When changes are made, we will revise the "Effective Date" at the top of this policy and may also provide additional notice on our homepage or via email. We encourage you to review the policy regularly to stay informed about our practices.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Contact Us',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'If you have any questions or concerns about this Privacy Policy or our data practices, please contact us at:',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '[Your Company Name] Email: [Your Support/Privacy Email Address] Phone: [Your Phone Number (Optional)]',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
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

// Fixed NavBarItem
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
      onTap: () => debugPrint('$label tapped'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
