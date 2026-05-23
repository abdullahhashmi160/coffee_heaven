// screens/menu_category_tea_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class MenuCategoryTeaScreen extends StatelessWidget {
  const MenuCategoryTeaScreen({super.key});

  final List<Map<String, dynamic>> teas = const [
    {
      'name': 'Green Tea',
      'price': 2.5,
      'image': 'https://plus.unsplash.com/premium_photo-1694540110881-84add98c0a75?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Z3JlZW4lMjB0ZWF8ZW58MHx8MHx8fDA%3D'
    },
    {
      'name': 'Black Tea',
      'price': 2.0,
      'image': 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=400'
    },
    {
      'name': 'Chai Latte',
      'price': 4.0,
      'image': 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=400'
    },
    {
      'name': 'Chai Latte',
      'price': 4.0,
      'image': 'https://images.unsplash.com/photo-1671211702536-f864c42f360a?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGRhcmslMjB0ZWF8ZW58MHx8MHx8fDA%3D'
    },


  ];

  @override
  Widget build(BuildContext context) {
    return _buildGrid(teas, context);
  }

  Widget _buildGrid(List<Map<String, dynamic>> items, BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildCard(
          name: item['name'] as String,
          price: item['price'] as double,
          imageUrl: item['image'] as String,
          context: context,
        );
      },
    );
  }

  Widget _buildCard({
    required String name,
    required double price,
    required String imageUrl,
    required BuildContext context,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: kShadow,
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 100,
                color: kLightGray,
                child: const Icon(Icons.coffee, size: 40, color: kDarkBrown),
              ),
            ),
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kDarkBrown,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 14,
                    color: kDarkBrown.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

          // Add Button - Now uses Provider
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Provider.of<CartProvider>(context, listen: false).addItem(
                    name: name,
                    price: price,
                    imageUrl: imageUrl,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$name added to cart!'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kDarkBrown,
                  foregroundColor: kWhite,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}