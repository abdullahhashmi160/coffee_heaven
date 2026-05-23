// screens/menu_screen.dart
import 'package:flutter/material.dart';
import 'menu_category_coffee_screen.dart';
import 'menu_category_pastries_screen.dart';
import 'menu_category_tea_screen.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Menu',
          style: TextStyle(color: kWhite, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: kDarkBrown,
            child: TabBar(
              controller: _tabController,
              labelColor: kWhite,
              unselectedLabelColor: kWhite.withOpacity(0.6),
              indicatorColor: kWhite,
              tabs: const [
                Tab(icon: Icon(Icons.local_cafe), text: 'Coffee'),
                Tab(icon: Icon(Icons.cookie), text: 'Pastries'),
                Tab(icon: Icon(Icons.coffee), text: 'Tea'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                MenuCategoryCoffeeScreen(),
                MenuCategoryPastriesScreen(),
                MenuCategoryTeaScreen(),
              ],
            ),
          ),
        ],
      ),
      // ONLY ONE BOTTOM NAVIGATION BAR
      bottomNavigationBar: const CustomBottomNavigationBar(current: 'order'),
    );
  }
}

// Reusable Bottom Navigation Bar
class CustomBottomNavigationBar extends StatelessWidget {
  final String current;
  const CustomBottomNavigationBar({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    const Color active = kDarkBrown;
    const Color inactive = Color(0xFFA0A0A0);

    return Container(
      decoration: const BoxDecoration(
        color: kWhite,
        border: Border(top: BorderSide(color: Colors.grey, width: 0.1)),
      ),
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home, 'Home', inactive, current == 'home', () => Navigator.pushNamed(context, '/')),
          _navItem(Icons.shopping_cart, 'Order', current == 'order' ? active : inactive, current == 'order', () {}),
          _navItem(Icons.person, 'Profile', inactive, current == 'profile', () => Navigator.pushNamed(context, '/profile')),
          _navItem(Icons.card_giftcard, 'Rewards', inactive, current == 'rewards', () => Navigator.pushNamed(context, '/rewards')),
          _navItem(Icons.more_horiz, 'More', inactive, current == 'more', () {}),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, Color color, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: active ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}