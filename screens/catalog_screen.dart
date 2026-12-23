import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/card_product.dart';
import 'add_product_screen.dart';


class CatalogScreen extends StatelessWidget{
  
  @override
  Widget build(BuildContext context) {
     return Scaffold(
        appBar: AppBar(
          title: const Text("Product Catalog"),
          elevation: 10,
          backgroundColor: Color.fromARGB(255, 104, 26, 26),
          leading: Icon(
            Icons.store_rounded,
            size:30),
        ),
        body: ListView.builder(
        itemCount: Product.All_PRODUCTS.length,
        itemBuilder: (ctx, index) {
          final product = Product.All_PRODUCTS[index];
          return CardProduct(product: product); 
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(
               builder: (context) => AddProductScreen()             
            )); 
         
        }, 
        label: const Text("Nouveau Produit"),
        icon:const Icon(Icons.add)
        ),
        
      );
  }

}

