// widgets/custom_bottom_navigation_bar.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;

class CustomBottomNavigationBar extends StatelessWidget {
  final String current;
  const CustomBottomNavigationBar({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final int cartItemCount = cart.itemCount;

    const Color active = kDarkBrown;
    const Color inactive = Color(0xFFA0A0A0);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey, width: 0.1)),
      ),
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home, 'Home', inactive, current == 'home', () => Navigator.pushNamed(context, '/main')),

          // Cart Tab with Badge
          Stack(
            children: [
              _navItem(
                Icons.shopping_cart,
                'Cart',
                current == 'cart' ? active : inactive,
                current == 'cart',
                    () => Navigator.pushNamed(context, '/cart'),
              ),
              if (cartItemCount > 0)
                Positioned(
                  right: 18,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                    child: Center(
                      child: Text(
                        '$cartItemCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          _navItem(Icons.person, 'Profile', inactive, current == 'profile', () => Navigator.pushNamed(context, '/profile')),
          _navItem(Icons.card_giftcard, 'Rewards', inactive, current == 'rewards', () => Navigator.pushNamed(context, '/rewards')),
          _navItem(Icons.more_horiz, 'More', inactive, current == 'more', () {}), // Modal handled in MainScreen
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