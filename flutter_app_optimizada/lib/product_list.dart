// lib/product_list.dart
import 'package:flutter/material.dart';
import 'product.dart';
import 'product_card.dart';

class ProductListScreen extends StatelessWidget {
  final List<Product> products = generateProducts();

  // ✅ Sin 'const'
  ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería de Productos')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          // ✅ Solo pasamos 'product'
          return ProductCard(product: products[index]);
        },
      ),
    );
  }
}
