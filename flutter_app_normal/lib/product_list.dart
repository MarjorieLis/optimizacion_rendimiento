import 'package:flutter/material.dart';
import 'product.dart';
import 'product_card.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final List<Product> products = generateProducts();
  final List<int> favorites = [];

  @override
  void initState() {
    super.initState();
    // Simula carga pesada
    Future.delayed(const Duration(seconds: 1), () {
      // Inicialización innecesaria que ralentiza
      debugPrint("Datos cargados");
    });
  }

  void toggleFavorite(int productId) {
    setState(() {
      if (favorites.contains(productId)) {
        favorites.remove(productId);
      } else {
        favorites.add(productId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería de Productos')),
      body: ListView(
        children: products.map((product) {
          return ProductCard(
            product: product,
            onFavoriteToggle: () => toggleFavorite(product.id),
          );
        }).toList(),
      ),
    );
  }
}