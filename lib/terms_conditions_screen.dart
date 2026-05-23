import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms & Conditions')),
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
                  'Last Updated: October 20, 2025',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),

                const Text(
                  'Privacy Policy Highlights',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'This Privacy Policy describes the types of Personal Information we collect from and about you, how we may use and disclose such Personal Information, and your choices and legal rights with respect to such Personal Information and applies to any Personal Information collected about you by Restaurant Brands International Inc., or any of its companies, including without limitation the FIREHOUSE SUBS®, BURGER KING®, TIM HORTONS®, and POPEYES® restaurant brands (collectively, “RBI”), including when you do any of the following (collectively, the “Services”): (i) visit a BURGER KING®, TIM HORTONS®, POPEYES®, or FIREHOUSE SUBS® branded restaurant in the United States or in Canada, or (ii) use in the United States or in Canada any website, mobile or tablet application, digital in-restaurant kiosk, or other online service or platform of the BURGER KING® brand, the TIM HORTONS® brand, the POPEYES® brand, the FIREHOUSE SUBS® brand, or any other RBI company that links or refers to this Privacy Policy.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'By using the Services, you agree to the collection, use, and disclosure of your information as described in this Privacy Policy, and agree to our Terms of Service which are incorporated by reference. If you do not agree, please do not access or use our Services.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '1. Notice at Collection of Personal Information',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6D4C41)),
                ),

                const SizedBox(height: 10),
                const Text(
                  'For purposes of this Privacy Policy, when information identifies or is reasonably capable of being associated with, or could reasonably be linked, directly or indirectly, with you or your household, we refer to it as “Personal Information.”',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),

                const SizedBox(height: 10),
                const Text(
                  'We collect the categories of Personal Information identified below. As indicated in the chart, we engage in “sales,” “sharing,” and “targeted advertising” with respect to certain categories of Personal Information (as such terms are defined in applicable law) for marketing and analytics purposes when we disclose Personal Information to business partners and third parties, such as data analytics providers, advertising technology vendors, and social media platforms, as described in this Privacy Policy.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),

                const SizedBox(height: 10),
                const Text(
                  'To opt out of sales, sharing, and targeted advertising, please click on the Do Not Sell or Share My Personal Information link in our website footer. Please follow applicable instructions to turn off sales, sharing, or targeted advertising linked to your device and browser, including cookie identifiers, as well as to submit a request to opt out of sales, sharing, or targeted advertising with respect to Personal Information tied to your account. To directly access the account opt out page, please click here. You may also choose to enable online, where available, a universal tool that automatically communicates your opt-out preferences, such as the Global Privacy Control (“GPC”). We will process the GPC signal as a request to opt out.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),


                const SizedBox(height: 20),
                const Text(
                  '2. Our Collection of Personal Information',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'We collect Personal Information you give us when you use the Services. For example, we may ask for your name, e-mail address, year of birth, gender, street address, or mobile phone number when you: visit one of our restaurants, visit one of our websites or use one of our Services, contact us by telephone or through our website or chatbot about a question or concern, create an account with us, buy a stored-value card in-restaurant or online, participate in a survey or promotion, or take advantage of our in-restaurant Wi-Fi service. We may collect payment information, such as your credit card number, security code and expiration date, to process a financial transaction you have requested. We also may collect information about the products you buy, including where and how frequently you buy them, your use of coupons and stored-value cards, and the rewards you earn through our loyalty programs so that we can learn more about your interests and better serve you.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)),
                ),
                const SizedBox(height: 20),
                const Text(
                  '3. Our Disclosure of Personal Information',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'We may disclose your Personal Information for other reasons that we will describe at the time of information collection or prior to disclosing your information. We may also provide deidentified or aggregated information to third parties to describe how our customers are using the Services. This information is not considered Personal Information.',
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
                  '4. Your Privacy Rights and Choices',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'You have the right to know what Personal Information we have collected about you, including the categories of sources from which the Personal Information is collected, the business or commercial purpose for collecting, selling, or sharing Personal Information, the categories of third parties to whom we disclose Personal Information, the categories of Personal Information disclosed to third parties, and the specific pieces of Personal Information we have collected about you.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '5. Other Important Information',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C41),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Our Services are intended for a general audience. We do not direct our Services to children or minors under thirteen (13), nor do we knowingly solicit or collect any Personal Information from children or minors under the age of thirteen (13). We do not knowingly engage in “sales,” “sharing,” or “targeted advertising” (as such terms are defined in applicable law) with respect to Personal Information of individuals under the age of eighteen (18). If you are a parent or legal guardian and think that your child has given us data, you can contact us in writing or by email as provided below under the sub-section titled “Questions.” Please mark your inquiries “Children’s Privacy Information Request.” If we learn that a child or minor has provided Personal Information through our Services, we will use reasonable efforts to remove such information from our files.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 14, color: Color(0xFF6D4C41)
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Please contact our Privacy Officer at privacy@rbi.com with any questions or concerns about this Privacy Policy or the manner in which we treat your Personal Information. In addition, you may contact us at 1-888-601-1616 or by clicking on this link. Whichever way you elect to contact us, we may ask that you confirm and verify your identity.',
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