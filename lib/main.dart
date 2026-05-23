// main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'models/cart_provider.dart';

// Screens
import '/search_screen.dart';
import '/splash_screen.dart';
import '/onboarding_screen1.dart';
import '/onboarding_screen2.dart';
import '/onboarding_screen3.dart';
import '/login_screen.dart';
import '/signup_screen.dart';
import '/forgot_password_screen.dart';
import '/main_screen.dart';
import '/home_screen.dart';
import '/menu_screen.dart';
import '/menu_category_coffee_screen.dart';
import '/menu_category_tea_screen.dart';
import '/menu_category_pastries_screen.dart';
import '/cart_screen.dart';
import '/checkout_screen.dart';
import '/payment_screen.dart';
import '/locations_screen.dart';
import '/location_detail_screen.dart';
import '/profile_screen.dart';
import '/edit_profile_screen.dart';
import '/rewards_screen.dart';
import '/order_history_screen.dart';
import '/favorites_screen.dart';
import '/settings_screen.dart';
import '/notifications_screen.dart';
import '/search_screen.dart';
import '/promotions_screen.dart';
import '/customize_item_screen.dart';
import '/pickup_options_screen.dart';
import '/delivery_options_screen.dart';
import '/loyalty_card_screen.dart';
import '/feedback_screen.dart';
import '/about_us_screen.dart';
import '/terms_conditions_screen.dart';
import '/privacy_policy_screen.dart';
import '/help_support_screen.dart';
import '/faq_screen.dart';
import '/notification_settings_screen.dart';
import '/payment_methods_screen.dart';
import '/add_payment_method_screen.dart';
import '/order_tracking_screen.dart';
import '/referral_screen.dart';
import '/seasonal_menu_screen.dart';
import '/gift_cards_screen.dart';
import '/subscriptions_screen.dart';
import '/events_screen.dart';
import '/blog_screen.dart';
import '/contact_us_screen.dart';
import '/error_screen.dart';
import '/landing.dart';
import '/pickup_screen.dart';
import '/delivery_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const CoffeeShopApp(),
    ),
  );
}

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Haven',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6D4C41),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6D4C41),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding1': (context) => const OnboardingScreen1(),
        '/onboarding2': (context) => const OnboardingScreen2(),
        '/onboarding3': (context) => const OnboardingScreen3(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/forgot_password': (context) => const ForgotPasswordScreen(),
        '/main': (context) => const MainScreen(),
        '/home': (context) => const HomeScreen(),
        '/menu': (context) => const MenuScreen(),
        '/menu_coffee': (context) => const MenuCategoryCoffeeScreen(),
        '/menu_tea': (context) => const MenuCategoryTeaScreen(),
        '/menu_pastries': (context) => const MenuCategoryPastriesScreen(),
        '/cart': (context) => const CartScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/locations': (context) => const LocationsScreen(),
        '/location_detail': (context) => LocationDetailScreen(
          name: ModalRoute.of(context)?.settings.arguments as String? ?? 'Default',
          address: '',
          hours: '',
          phone: '',
          lat: '0',
          lng: '0',
        ),
        '/profile': (context) => const ProfileScreen(),
        '/edit_profile': (context) => const EditProfileScreen(),
        '/rewards': (context) => const RewardsScreen(),
        '/order_history': (context) => const OrderHistoryScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/promotions': (context) => const PromotionsScreen(),
        '/customize_item': (context) => const CustomizeItemScreen(),
        '/pickup_options': (context) => const PickupOptionsScreen(),
        '/delivery_options': (context) => const DeliveryOptionsScreen(),
        '/loyalty_card': (context) => const LoyaltyCardScreen(),
        '/feedback': (context) => const FeedbackScreen(),
        '/about_us': (context) => const AboutUsScreen(),
        '/terms_conditions': (context) => const TermsConditionsScreen(),
        '/privacy_policy': (context) => const PrivacyPolicyScreen(),
        '/help_support': (context) => const HelpSupportScreen(),
        '/faq': (context) => const FaqScreen(),
        '/notification_settings': (context) => const NotificationSettingsScreen(),
        '/payment_methods': (context) => const PaymentMethodsScreen(),
        '/add_payment_method': (context) => const AddPaymentMethodScreen(),
        '/order_tracking': (context) => const OrderTrackingScreen(),
        '/referral': (context) => const ReferralScreen(),
        '/seasonal_menu': (context) => const SeasonalMenuScreen(),
        '/gift_cards': (context) => const GiftCardsScreen(),
        '/subscriptions': (context) => const SubscriptionsScreen(),
        '/events': (context) => const EventsScreen(),
        '/blog': (context) => const BlogScreen(),
        '/contact_us': (context) => const ContactUsScreen(),
        '/landing': (context) => const LandingScreen(),
        '/pickup': (context) => const PickupScreen(),
        '/delivery': (context) => const DeliveryScreen(),
        '/error': (context) => const ErrorScreen(),
        // '/order_confirmation' is NOT here — it's pushed with data from Checkout
      },
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (context) => const ErrorScreen(),
      ),
    );
  }
}