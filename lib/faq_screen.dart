// screens/faq_screen.dart
import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  // -----------------------------------------------------------------
  //  FAQ data – you can move this to a separate file if it grows
  // -----------------------------------------------------------------
  static const List<Map<String, String>> _faqs = [

    {
      'question': 'How to order?',
      'answer':
      'You can place an order by navigating to the menu, selecting your items, and proceeding to checkout.'
    },
    {
      'question': 'What are the delivery options?',
      'answer':
      'We offer delivery and pickup options; select your preference on the landing screen.'
    },
    {
      'question': 'How can I track my order?',
      'answer':
      'Use the order tracking feature in the app under your profile after placing an order.'
    },
    {
      'question': 'What payment methods are accepted?',
      'answer':
      'We accept credit/debit cards and mobile payments via the payment methods section.'
    },
    {
      'question': 'How do I earn loyalty points?',
      'answer':
      'Earn points on every purchase, which can be tracked in the rewards section.'
    },
    {
      'question': 'Can I cancel an order?',
      'answer':
      'Yes, you can cancel an order before it’s prepared; check the order history for details.'
    },
    {
      'question': 'How to contact support?',
      'answer':
      'Reach us via the help support section or contact us page in the app.'
    },
    {
      'question': 'What are the store hours?',
      'answer':
      'Store hours vary by location; view details in the locations section.'
    },
    {
      'question': 'How to update my profile?',
      'answer':
      'Go to the profile screen and select edit profile to update your details.'
    },
    {
      'question': 'Are there any promotions?',
      'answer':
      'Check the promotions section for current offers and seasonal deals.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // White background

      // -------------------------------------------------------------
      //  AppBar with back arrow
      // -------------------------------------------------------------
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D4C41),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'FAQs',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),

      // -------------------------------------------------------------
      //  FAQ List
      // -------------------------------------------------------------
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        itemBuilder: (context, index) {
          final faq = _faqs[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _FaqCard(
              question: faq['question']!,
              answer: faq['answer']!,
            ),
          );
        },
      ),
    );
  }
}

// -----------------------------------------------------------------
//  Re-usable FAQ Card with shadow (no border)
// -----------------------------------------------------------------
class _FaqCard extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqCard({
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ExpansionTile(
        // Arrow indicator (default chevron)
        trailing: const Icon(
          Icons.keyboard_arrow_down,
          color: Color(0xFF6D4C41),
        ),
        title: Text(
          question,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6D4C41),
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),
        ],
        collapsedBackgroundColor: Colors.transparent,
        backgroundColor: Colors.transparent,
      ),
    );
  }
}