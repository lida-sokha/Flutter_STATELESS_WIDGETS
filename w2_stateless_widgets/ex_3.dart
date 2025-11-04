import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue,
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              ProductCard(products: Product.Dart),
              const SizedBox(height: 20),
              ProductCard(products: Product.Flutter),
              const SizedBox(height: 20,),
              ProductCard(products: Product.Firebase),
              const SizedBox(height: 20,)
            ],
          ),
        ),
      ),
    ),
  );
}

enum Product { Dart, Flutter, Firebase }

class ProductCard extends StatelessWidget {
  final Product products;
  ProductCard({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    String title;
    String description;
    String image;

    switch (products) {
      case Product.Dart:
        title = "Dart";
        description = "the best object language";
        image = "assets/images/dart.png";
        break;
      case Product.Flutter:
        title = "Flutter";
        description = "the best mobile widget library";
        image = "assets/images/flutter.png";
        break;
      case Product.Firebase:
        title = "Firebase";
        description = " the best cloud database";
        image = "assets/images/firebase.png";
        break;
    }
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Image.network(image, height: 80),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
