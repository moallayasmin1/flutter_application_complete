import "package:flutter/material.dart";
import 'package:product_manager56/widgets/favorite_button.dart';
import '../models/product.dart';
import './add_product_screen.dart';

class ProductDetailScreen extends StatelessWidget{
  Product product;
  ProductDetailScreen({required this.product});
  Row _stockStateBloc(){
    if(product.stockState){
      return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check_circle, color:Colors.green, size: 30,),
        Text("disponible",style: TextStyle(color:Colors.green, fontSize: 16))
      ],
    );
    }
    else{
      return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.cancel, color:Colors.red, size:30),
        Text("en rupture de stock!! ", style: TextStyle(color:Colors.red, fontSize: 16),)
      ],
    );
    }
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text(product.name),
         leading: Icon(
            Icons.store_rounded,
            size:30),
          actions: [
            IconButton(
              onPressed: (){
                Navigator.of(context).pop();
              }, 
              icon: Icon(Icons.arrow_back_sharp)
            )
          ],
      ),
      body:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              flex:5,
              child:Image(image:AssetImage(product.imageUrl!=null ? product.imageUrl! : "assets/images/shopping.png")) 
              ),
            Expanded(
              flex:1,
              child: Text(
                product.name,
                style:TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 94, 32, 160))
                )
              ),
            Expanded(
              flex:2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  product.description,
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.justify
                  ),
              )
              ),
            Expanded(
              flex: 1,
              child:Container(
                color: product.stockState ? const Color.fromARGB(40, 0, 150, 135):Color.fromARGB(40, 172, 79, 97),
                child: Row(
                  children: [
                    Expanded(flex:1, child: _stockStateBloc()), 
                     Expanded(child: FavoriteButton())         
                    ]
                  ),
              ), 
              ),
            
          ],
          ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
               builder: (context) => AddProductScreen()             
          )); 
        },
        tooltip: 'Ajouter un nouveau produit',
        child: const Icon(Icons.add),
      ),
    );
  }

}