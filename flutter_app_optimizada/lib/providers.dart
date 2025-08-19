import 'package:flutter_riverpod/flutter_riverpod.dart';

// Proveedor para el conjunto de productos favoritos
final favoritesProvider = StateProvider<Set<int>>((ref) => {});