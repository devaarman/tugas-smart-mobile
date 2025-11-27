import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/Item.dart';
import 'AddSaleScreen.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  List<Item> foodItems = [
    Item(
      id: null,
      name: 'Nasi Goreng',
      type: 'makanan',
      sellingPrice: 25000,
      purchasePrice: 15000,
      stock: 20,
    ),
    Item(
      id: null,
      name: 'Ayam Bakar',
      type: 'makanan',
      sellingPrice: 30000,
      purchasePrice: 18000,
      stock: 15,
    ),
    Item(
      id: null,
      name: 'Sate Ayam',
      type: 'makanan',
      sellingPrice: 20000,
      purchasePrice: 12000,
      stock: 25,
    ),
    Item(
      id: null,
      name: 'Bakso',
      type: 'makanan',
      sellingPrice: 15000,
      purchasePrice: 9000,
      stock: 30,
    ),
    Item(
      id: null,
      name: 'Mie Goreng',
      type: 'makanan',
      sellingPrice: 18000,
      purchasePrice: 11000,
      stock: 18,
    ),
    Item(
      id: null,
      name: 'Rendang',
      type: 'makanan',
      sellingPrice: 35000,
      purchasePrice: 25000,
      stock: 12,
    ),
  ];


  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 93, 166, 229),
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: _isSearching
          ? TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search sales...',
                border: InputBorder.none,
              ),
              onChanged: (value) {
                setState(() {});
              },
            )
          : const Text('Penjualan'),
      actions: [
        if (_isSearching)
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              setState(() {
                _isSearching = false;
                _searchController.clear();
              });
            },
          )
        else
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = true;
              });
            },
          ),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const AddSaleScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: foodItems.length,
        itemBuilder: (context, index) {
          final item = foodItems[index];
          return ProductCard(item: item);
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Item item;

  const ProductCard({super.key, required this.item});

  ImageProvider _getImageProvider(Item item) {
    switch (item.name) {
      case 'Nasi Goreng':
        return const AssetImage('assets/images/nasi_goreng.jpg');
      case 'Bakso':
        return NetworkImage('https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=150&h=150&fit=crop');
      case 'Ayam Bakar':
        return NetworkImage('https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=150&h=150&fit=crop');
      case 'Sate Ayam':
        return NetworkImage('https://images.unsplash.com/photo-1529042410759-befb1204b468?w=150&h=150&fit=crop');
      case 'Mie Goreng':
        return NetworkImage('https://images.unsplash.com/photo-1585032226651-759b368d7246?w=150&h=150&fit=crop');
      case 'Rendang':
        return NetworkImage('https://images.unsplash.com/photo-1565299507177-b0ac66763828?w=150&h=150&fit=crop');
      default:
        return NetworkImage('https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                image: DecorationImage(
                  image: _getImageProvider(item),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Product Details
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Price
                  Text(
                    'Rp ${item.sellingPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Stock
                  Text(
                    'Stock: ${item.stock}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const Spacer(),
                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Add to cart logic here
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.name} added to cart!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                      ),
                      child: const Text('Tambah ke Keranjang'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}