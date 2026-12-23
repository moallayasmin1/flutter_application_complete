import 'package:flutter/material.dart';

class FavoriteButton extends StatefulWidget{
  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
  
}

class _FavoriteButtonState extends State<FavoriteButton>{
 bool _isFavorite=false;
 void _toggleFavorite(){
  _isFavorite = !_isFavorite;
    setState(() {
      
    });  
 }
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _toggleFavorite, 
      icon: Icon(
        _isFavorite ? Icons.favorite_sharp : Icons.favorite_border_sharp,
        color: _isFavorite ? Colors.redAccent : Colors.grey,
        size: 30
        )
      );
  }

}
