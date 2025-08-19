// lib/product.dart
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });
}

// Genera 100 productos usando 7 imágenes
List<Product> generateProducts() {
  return List.generate(100, (index) {
    final imageNumber = (index % 7) + 1;
    return Product(
      id: index + 1,
      name: 'Producto ${index + 1}',
      description: 'Descripción del producto ${index + 1}. Ideal para uso diario.',
      price: 19.99 + index,
      image: 'product$imageNumber',
    );
  });
}

