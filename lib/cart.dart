import 'dart:math';

import 'package:flutter/material.dart';

class Cartview extends StatefulWidget {
  final List<Map<String, String>> cartItems;

  const Cartview({
    super.key,
    required this.cartItems,
  });

  @override
  State<Cartview> createState() => _CartviewState(); // Fixed: Pointing to the correct State class
}

class _CartviewState extends State<Cartview> {
  // Fixed: Unique name starting with underscore

  List<List<Map<String , String>>> history = [] ;
  // Helper to calculate total (removes ₹ or $ symbols to do math)
  double _calculateTotal() {
    double total = 0;
    for (var item in widget.cartItems) {
      String priceString = item['price']?.replaceAll(RegExp(r'[^0-9]'), '') ??
          '0';
      total += double.tryParse(priceString) ?? 0;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Cart",
          style: TextStyle(fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent),
        ),
      ),
      body: widget.cartItems.isEmpty // Fixed: Using widget.cartItems
          ? _buildEmptyCart(context)
          : _buildCartList(context),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
              Icons.shopping_basket_outlined, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          const Text("Your cart is empty",
              style: TextStyle(fontSize: 20, color: Colors.grey)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
            child: const Text(
                "Go Back Shopping", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildCartList(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return _buildCartItem(context, item, index);
              },
            ),
          ),
      
          Container(
            margin: EdgeInsets.only(bottom: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Constrains the column to its content size
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text("MRP")),
                            Text("₹${_calculateTotal()}"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(height: 2, color: Colors.black12), // Changed to black12 for a subtler look
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: Text("Fee")),
                            Text("₹106"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(height: 2, color: Colors.black12),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: Text("Discounts")),
                            Text("₹${(_calculateTotal() / 80).toStringAsFixed(2)}"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(height: 2, color: Colors.black12),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Total",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text(
                              "₹${(_calculateTotal() + 106 + (_calculateTotal() / 80)).toStringAsFixed(2)}",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          title: const Text("Confirm"),
                          content: const Text("Do you want to proceed with the order?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("No"),
                            ),
                            TextButton(
                              onPressed: () {
                                // 1. Close the Confirmation Dialog
      
                                setState(() {

                                  history.add(widget.cartItems) ;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text("buy"),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );

                                  widget.cartItems.clear();
                                });
      
                                Navigator.pop(context);
      
                                // 2. Show the Congratulations Dialog
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    title: const Text("Congratulations! 🎉"),
                                    content: const Text("Your order has been placed successfully."),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("Awesome"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              child: const Text("Yes"),
                            ),
                          ],
                        ),
                      );
                    },
      
      
                    child: InkWell(
                      onTap: (){

                      },
                      child: Container(
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Center(
                          child: Text(
                            "Place Order",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, Map<String, String> item,
      int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            item['Image'] ?? '',
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.fastfood, size: 40),
          ),
        ),
        title: Text(
          item['title'] ?? 'Food Item',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          item['price'] ?? '₹0',
          style: const TextStyle(
              color: Colors.blueAccent, fontWeight: FontWeight.w600),
        ),
        trailing: IconButton(
          onPressed: () => _removeItem(index),
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
        ),
      ),
    );
  }

  void _removeItem(int index) {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (BuildContext context) =>
          AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            title: const Text('Remove Item'),
            content: Text('Are you sure you want to remove "${widget
                .cartItems[index]['title']}" from your cart?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                // Close dialog without doing anything
                child: const Text(
                    'Cancel', style: TextStyle(color: Colors.grey)),
              ),
              TextButton(
                onPressed: () {
                  // 1. Close the dialog
                  Navigator.pop(context);

                  // 2. Update the UI and the list
                  setState(() {
                    widget.cartItems.removeAt(index);
                  });

                  // 3. Optional: Show a quick confirmation snackbar
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(
                      content: Text("Item removed from cart"),
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text('Remove', style: TextStyle(
                    color: Colors.red, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
    );
  }
}