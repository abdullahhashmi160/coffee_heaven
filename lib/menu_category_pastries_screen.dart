// screens/menu_category_pastries_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);
const Color kShadow = Color.fromRGBO(0, 0, 0, 0.05);

class MenuCategoryPastriesScreen extends StatelessWidget {
  const MenuCategoryPastriesScreen({super.key});

  final List<Map<String, dynamic>> pastries = const [
    {
      'name': 'Croissant',
      'price': 3.0,
      'image': 'https://images.unsplash.com/photo-1623334044303-241021148842?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y3JvaXNzYW50fGVufDB8fDB8fHww'
    },
    {
      'name': 'Chocolate Muffin',
      'price': 3.5,
      'image': 'https://images.unsplash.com/photo-1655479481083-a72ae6fddf4c?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8Y2hvY29sYXRlJTIwbXVmZmlufGVufDB8fDB8fHww'
    },
    {
      'name': 'Danish Pastry',
      'price': 3.8,
      'image': 'https://images.unsplash.com/photo-1633785587635-a5c1df91fa90?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8ZGFuaXNoJTIwcGFzdHJ5fGVufDB8fDB8fHww'
    },
    {
      'name': 'Cream Puffs',
      'price': 3.8,
      'image': 'https://images.unsplash.com/photo-1707578365452-56abc4c38873?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8Y3JlYW0lMjBwdWZmc3xlbnwwfHwwfHx8MA%3D%3D'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return _buildGrid(pastries, context);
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
                child: const Icon(Icons.cookie, size: 40, color: kDarkBrown),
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