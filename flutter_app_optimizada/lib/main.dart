import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'product_list.dart';

void main() {
  runApp(
    const ProviderScope( // ✅ Este SÍ puede ser const (es un widget simple de Riverpod)
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galería de Productos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProductListScreen(), // ❌ quitamos 'const'
      debugShowCheckedModeBanner: false,
    );
  }
}