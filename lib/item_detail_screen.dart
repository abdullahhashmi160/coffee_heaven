// screens/item_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_provider.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kBeige = Color(0xFFC8A484);

class ItemDetailScreen extends StatefulWidget {
  final String name;
  final double price;
  final String imageUrl;
  final String description;

  const ItemDetailScreen({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.description = 'Hand-crafted with premium ingredients and love. Perfectly brewed for your enjoyment.',
  });

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  int _quantity = 1;
  String _size = 'Medium';
  bool _addMilk = false;
  int _sugarLevel = 0;

  bool _isFavorite = false;
  bool _isLoadingFavorite = true;

  @override
  void initState() {
    super.initState();
    _loadFavoriteStatus();
  }

  Future<void> _loadFavoriteStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isFavorite = prefs.getBool('favorite_${widget.name}') ?? false;
      _isLoadingFavorite = false;
    });
  }

  Future<void> _toggleFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final newStatus = !_isFavorite;
    await prefs.setBool('favorite_${widget.name}', newStatus);

    setState(() {
      _isFavorite = newStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(newStatus ? '${widget.name} added to favorites!' : '${widget.name} removed from favorites'),
        backgroundColor: newStatus ? Colors.green : Colors.orange,
      ),
    );
  }

  void _addToCart() {
    final cart = Provider.of<CartProvider>(context, listen: false);

    String customName = widget.name;
    if (_size != 'Medium') customName += ' ($_size)';
    if (_addMilk) customName += ' + Milk';
    if (_sugarLevel > 0) {
      final sugarText = ['Light', 'Normal', 'Extra'][_sugarLevel - 1];
      customName += ' ($sugarText Sugar)';
    }

    double adjustedPrice = widget.price;
    if (_size == 'Large') adjustedPrice += 1.0;
    if (_size == 'Small') adjustedPrice -= 0.5;

    cart.addItem(
      name: customName,
      price: adjustedPrice,
      imageUrl: widget.imageUrl,
      quantity: _quantity,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$_quantity × $customName added to cart!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBeige,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        title: Text(widget.name, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
        actions: [
          _isLoadingFavorite
              ? const SizedBox(width: 48)
              : IconButton(
            icon: AnimatedScale(
              scale: _isFavorite ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 300),
              child: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : Colors.white,
                size: 28,
              ),
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image
            Container(
              height: 350,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.name, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kDarkBrown)),
                  const SizedBox(height: 10),
                  Text('\$${widget.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: kDarkBrown)),
                  const SizedBox(height: 20),
                  Text(widget.description, style: TextStyle(fontSize: 16, color: kDarkBrown.withOpacity(0.8), height: 1.5)),

                  const SizedBox(height: 40),

                  // Customization
                  Text('Customize', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kDarkBrown)),
                  const SizedBox(height: 20),

                  // Size
                  Text('Size', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  Row(
                    children: [
                      _sizeOption('Small', -0.5),
                      _sizeOption('Medium', 0.0),
                      _sizeOption('Large', 1.0),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Milk
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Add Milk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      Switch(value: _addMilk, activeColor: kDarkBrown, onChanged: (val) => setState(() => _addMilk = val)),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Sugar
                  Text('Sugar Level', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  Slider(
                    value: _sugarLevel.toDouble(),
                    min: 0,
                    max: 3,
                    divisions: 3,
                    activeColor: kDarkBrown,
                    label: ['None', 'Light', 'Normal', 'Extra'][_sugarLevel],
                    onChanged: (val) => setState(() => _sugarLevel = val.round()),
                  ),

                  const SizedBox(height: 20),

                  // Quantity
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Quantity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      Row(
                        children: [
                          IconButton(onPressed: () => setState(() => _quantity = _quantity > 1 ? _quantity - 1 : 1), icon: Icon(Icons.remove_circle_outline, color: kDarkBrown)),
                          Text('$_quantity', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          IconButton(onPressed: () => setState(() => _quantity += 1), icon: Icon(Icons.add_circle_outline, color: kDarkBrown)),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 50),

                  // Add to Cart
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _addToCart,
                      style: ElevatedButton.styleFrom(backgroundColor: kDarkBrown, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                      child: Text('Add to Cart • \$${(widget.price * _quantity).toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(current: 'menu'),
    );
  }

  Widget _sizeOption(String size, double priceAdjust) {
    return Expanded(
      child: RadioListTile<String>(
        title: Text(size, style: TextStyle(fontWeight: FontWeight.w600)),
        value: size,
        groupValue: _size,
        activeColor: kDarkBrown,
        onChanged: (val) => setState(() => _size = val!),
      ),
    );
  }
}