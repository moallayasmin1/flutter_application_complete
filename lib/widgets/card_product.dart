import 'package:flutter/material.dart';
import '../screens/product_detail_screen.dart';
import '../models/product.dart';

class CardProduct extends StatelessWidget{
  Product product;
  CardProduct({required this.product}); 
Widget _verifImage(){
 /* if(product.imageUrl==null){
    return Icon(Icons.shop_2_outlined, size:50);
  }
  else{
    return Image(image: AssetImage(product.imageUrl!));
    }*/
    return product.imageUrl==null ? Icon(Icons.shop_2_outlined, size:50):Image(image: AssetImage(product.imageUrl!));
}

  @override
  Widget build(BuildContext context) {
   return Card(
      margin: const EdgeInsets.all(20),
      shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      color:Color.fromARGB(255, 202, 243, 245),
      child:InkWell(
        splashColor: Colors.red.withAlpha(50),
        child: ListTile(
          //leading: Icon(Icons.shop_2_outlined, size:50),
          //leading: Image(image: AssetImage("assets/images/shopping.png")),
          leading:_verifImage(),
          title: Text(product.name),
          subtitle: Text("${product.price} TND"),
          trailing: Icon(Icons.arrow_circle_right_sharp),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProductDetailScreen(product: product,)),
            ); 
        
          },
          onLongPress: (){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Appui long détecté sur : ${product.name}',
                style: TextStyle(fontSize: 30),),
              duration: const Duration(milliseconds: 1500),
            ),
          );
        },
        ),
      )
      //Text(product.name)
   );
  }

}