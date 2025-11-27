import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../components/components.dart';
import 'BarcodeScannerScreen.dart';
import 'PaymentMethodScreen.dart';

class AddSaleScreen extends StatefulWidget {
  const AddSaleScreen({super.key});

  @override
  State<AddSaleScreen> createState() => _AddSaleScreenState();
}

class _AddSaleScreenState extends State<AddSaleScreen> {
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  final List<CartItem> _cartItems = [];
  List<Item> _allItems = [];
  List<Item> _filteredItems = [];
  bool _isScanning = false;

  @override
  void initState() {
    super.initState();
    _loadItems();
    _searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    _barcodeController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadItems() async {
    await context.read<ItemsProvider>().fetchItems();
    setState(() {
      _allItems = context.read<ItemsProvider>().items;
      _filteredItems = _allItems;
    });
  }

  void _filterItems() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredItems = _allItems.where((item) =>
        item.name.toLowerCase().contains(query) ||
        item.type.toLowerCase().contains(query)
      ).toList();
    });
  }

  void _addToCart(Item item) {
    setState(() {
      final existingIndex = _cartItems.indexWhere((cartItem) => cartItem.item.id == item.id);
      if (existingIndex >= 0) {
        _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
          quantity: _cartItems[existingIndex].quantity + 1
        );
      } else {
        _cartItems.add(CartItem(item: item));
      }
    });
  }

  void _updateQuantity(int index, int quantity) {
    if (quantity <= 0) {
      setState(() {
        _cartItems.removeAt(index);
      });
    } else {
      setState(() {
        _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
      });
    }
  }

  double get _totalAmount => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  Future<void> _scanBarcode() async {
    setState(() {
      _isScanning = true;
    });
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => BarcodeScannerScreen(),
      ),
    );

    if (result != null && result.isNotEmpty) {
      _barcodeController.text = result;
      _searchItemByBarcode(result);
    }
    setState(() {
      _isScanning = false;
    });
  }

  void _searchItemByBarcode(String barcode) {
    try {
      final item = _allItems.firstWhere(
        (item) => item.barcode == barcode,
      );

      _addToCart(item);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Added ${item.name} to cart')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Item not found for this barcode')),
      );
    }
  }

  Future<void> _processPayment() async {
    if (_cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cart is empty')),
      );
      return;
    }

    // Navigate to payment method selection
    final selectedPaymentMethod = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentMethodScreen(totalAmount: _totalAmount),
      ),
    );

    if (selectedPaymentMethod == null) {
      // User cancelled payment method selection
      return;
    }

    final sale = Sale(
      transactionDate: DateTime.now().toIso8601String().split('T')[0],
      totalAmount: _totalAmount,
      paymentMethod: selectedPaymentMethod,
      items: _cartItems.map((cartItem) =>
        SaleItem(
          itemId: cartItem.item.id!,
          quantity: cartItem.quantity,
          price: cartItem.item.sellingPrice,
        )
      ).toList(),
    );

    try {
      await context.read<SalesProvider>().addSale(sale);
      setState(() {
        _cartItems.clear();
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sale completed successfully')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to process sale: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 93, 166, 229),
      appBar: AppBar(
        title: const Text('New Transaction'),
        backgroundColor: const Color(0xFF0A1A3A),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Barcode Input Section
          CustomCard(
            margin: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Scan or Enter Barcode',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A1A3A),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _barcodeController,
                        labelText: 'Barcode',
                        hintText: 'Enter barcode manually',
                        prefixIcon: const Icon(Icons.qr_code),
                      ),
                    ),
                    const SizedBox(width: 12),
                    CustomButton(
                      text: 'Scan',
                      onPressed: _isScanning ? null : _scanBarcode,
                      variant: ButtonVariant.secondary,
                      width: 80,
                      isLoading: _isScanning,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Product Search and List
          Expanded(
            child: Column(
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: CustomTextField(
                    controller: _searchController,
                    labelText: 'Search Products',
                    hintText: 'Search by name or type',
                    prefixIcon: const Icon(Icons.search),
                  ),
                ),

                // Product List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      return CustomCard(
                        margin: const EdgeInsets.only(bottom: 8),
                        onTap: () => _addToCart(item),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0A1A3A),
                                    ),
                                  ),
                                  Text(
                                    item.type,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  Text(
                                    'Stock: ${item.stock}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Rp ${item.sellingPrice.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2563EB),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(
                              Icons.add_circle,
                              color: Color(0xFF2563EB),
                              size: 24,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Cart Summary and Pay Button
          if (_cartItems.isNotEmpty)
            CustomCard(
              margin: const EdgeInsets.all(16),
              color: const Color(0xFFF1F5F9),
              child: Column(
                children: [
                  const Text(
                    'Cart Summary',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1A3A),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _cartItems.length,
                      itemBuilder: (context, index) {
                        final cartItem = _cartItems[index];
                        return Container(
                          width: 100,
                          margin: const EdgeInsets.only(right: 8),
                          child: Column(
                            children: [
                              Text(
                                cartItem.item.name,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 16),
                                    onPressed: () => _updateQuantity(index, cartItem.quantity - 1),
                                  ),
                                  Text('${cartItem.quantity}'),
                                  IconButton(
                                    icon: const Icon(Icons.add, size: 16),
                                    onPressed: () => _updateQuantity(index, cartItem.quantity + 1),
                                  ),
                                ],
                              ),
                              Text(
                                'Rp ${cartItem.totalPrice.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF2563EB),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A1A3A),
                        ),
                      ),
                      Text(
                        'Rp ${_totalAmount.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2563EB),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: 'Pay Now',
                    onPressed: _processPayment,
                    variant: ButtonVariant.primary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}