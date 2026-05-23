// screens/search_screen.dart
import 'package:flutter/material.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kLightGray = Color(0xFFF2F2F2);

class SearchScreen extends SearchDelegate<String> {
  final List<Map<String, dynamic>> allItems = [
    // Coffee
    {'name': 'Americano', 'price': 3.5, 'category': 'Coffee', 'image': 'https://images.unsplash.com/photo-1551030173-122aabc4c194?w=400'},
    {'name': 'Espresso', 'price': 3.0, 'category': 'Coffee', 'image': 'https://images.unsplash.com/photo-1577968893968-9d15a6e56d3d?w=400'},
    {'name': 'Cappuccino', 'price': 4.0, 'category': 'Coffee', 'image': 'https://images.unsplash.com/photo-1517251793997-3b2d2c3d7a5e?w=400'},
    {'name': 'Latte', 'price': 4.5, 'category': 'Coffee', 'image': 'https://images.unsplash.com/photo-1512568400610-62da28bc8a13?w=400'},
    // Pastries
    {'name': 'Croissant', 'price': 3.0, 'category': 'Pastries', 'image': 'https://images.unsplash.com/photo-1551107696-a4b0c5a0d4a2?w=400'},
    {'name': 'Chocolate Muffin', 'price': 3.5, 'category': 'Pastries', 'image': 'https://images.unsplash.com/photo-1607472586890-0a9d5d9d9a8c?w=400'},
    {'name': 'Danish Pastry', 'price': 3.8, 'category': 'Pastries', 'image': 'https://images.unsplash.com/photo-1622621711544-321c2a7d723f?w=400'},
    // Tea
    {'name': 'Green Tea', 'price': 2.5, 'category': 'Tea', 'image': 'https://images.unsplash.com/photo-1622480929858-6b9d8d6d2e6a?w=400'},
    {'name': 'Black Tea', 'price': 2.0, 'category': 'Tea', 'image': 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=400'},
    {'name': 'Chai Latte', 'price': 4.0, 'category': 'Tea', 'image': 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=400'},
  ];

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults();
  }

  Widget _buildSearchResults() {
    final results = allItems.where((item) => item['name'].toLowerCase().contains(query.toLowerCase())).toList();

    if (query.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 100, color: kDarkBrown.withOpacity(0.3)),
            const SizedBox(height: 20),
            Text('Search for coffee, tea, or pastries', style: TextStyle(fontSize: 18, color: kDarkBrown.withOpacity(0.6))),
          ],
        ),
      );
    }

    if (results.isEmpty) {
      return Center(
        child: Text('No results found for "$query"', style: TextStyle(fontSize: 18, color: kDarkBrown)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final item = results[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(item['image'], width: 60, height: 60, fit: BoxFit.cover),
            ),
            title: Text(item['name'], style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${item['category']} • \$${item['price']}'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Close search and go to detail (you can expand this later)
              close(context, item['name']);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Selected: ${item['name']}')),
              );
            },
          ),
        );
      },
    );
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: kDarkBrown,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.white70),
        border: InputBorder.none,
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}