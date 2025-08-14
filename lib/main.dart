import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, dynamic>> houseList = [
    {"name": "Bungalow", "image": "assets/images/bungalow.jpg", "price": 120000},
    {"name": "Mansion", "image": "assets/images/mansion.jpg", "price": 500000},
    {"name": "Minimal Design", "image": "assets/images/minimal.jpg", "price": 80000},
    {"name": "Villa", "image": "assets/images/villa1.jpg", "price": 300000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Exterior Design Catalog"),
        backgroundColor: Colors.deepPurple.shade200,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: houseList
            .map((house) => MyListItem(
                  houseName: house["name"],
                  imageUrl: house["image"],
                  price: house["price"].toDouble(),
                ))
            .toList(),
      ),
    );
  }
}

class MyListItem extends StatelessWidget {
  final String houseName, imageUrl;
  final double price;

  MyListItem({
    super.key,
    required this.houseName,
    required this.imageUrl,
    required this.price,
  });

  // Format currency to Indian Rupee
  final inFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0, // removes .00
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 200,
            height: 200,
            child: Image.asset(
              imageUrl,
              width: 160,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  houseName,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 20),
                Text(
                  inFormat.format(price),
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Handle "View Details" action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple.shade100,
                    foregroundColor: Colors.deepPurple,
                  ),
                  child: const Text("Buy Now"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
