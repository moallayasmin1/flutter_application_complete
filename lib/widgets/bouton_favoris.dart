//lib/widgets/bouton_favoris.dart
import 'package:flutter/material.dart';

class BoutonFavoris extends StatefulWidget {
  const BoutonFavoris({super.key});

  @override
  State<BoutonFavoris> createState() => _BoutonFavorisState();
}

class _BoutonFavorisState extends State<BoutonFavoris> {
  bool isFavorite = false;
  dynamic toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        toggleFavorite();
      },

      icon: Icon(
        isFavorite ? Icons.favorite_outlined : Icons.favorite_border,
        color: isFavorite ? Colors.red : Colors.grey,
        size: 30,
      ),

      tooltip: 'Ajouter aux favoris',
    );
  }
}
