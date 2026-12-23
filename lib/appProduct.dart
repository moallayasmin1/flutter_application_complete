//lib/appProduct.dart
import 'package:flutter/material.dart';
import 'screens/catalog_screen.dart';

class AppProduct extends StatelessWidget {
  const AppProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Manager',

      theme: ThemeData(
        primarySwatch: Colors.brown,
      ),

      home: const CatalogScreen(),
    );
  }
}
