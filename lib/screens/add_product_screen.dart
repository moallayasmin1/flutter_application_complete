import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget{
  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
   

}

class _AddProductScreenState  extends State<AddProductScreen>{
  bool _isAvailable=true;

  TextEditingController _nameController=TextEditingController();

  TextEditingController _priceController=TextEditingController();
  TextEditingController _descController=TextEditingController();
  String message="";
  void _add(){
    setState(() {  
    message="Nom: ${_nameController.text}\n Prix: ${_priceController.text} \n Description : ${_descController.text} \n"+(_isAvailable ? "Disponible " : "En rupture de stock");
    });
    ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:
                    Text(message,
                      style: TextStyle(fontSize: 25),),
                duration: const Duration(milliseconds: 4000),
              ),
            );
  }

  void _clear(){
  _nameController.text="";
  _priceController.text="";
  _descController.text="";
  setState(() {
    
  });
  message="";
  _isAvailable=true;
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ajouter nouveau produit"),
      ),
      body:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                icon:Icon(Icons.redeem_sharp),
                labelText: 'Nom du Produit',
                border: OutlineInputBorder()
              ),
              keyboardType: TextInputType.name,
              controller: _nameController,
            ),
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                icon:Icon(Icons.attach_money_sharp),
                labelText: 'Prix (TND)',
                border: OutlineInputBorder()
              ),
              keyboardType: TextInputType.number,
              controller: _priceController,
            ),
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                icon:Icon(Icons.description_sharp),
                labelText: 'Description détaillée',
                border: OutlineInputBorder()
              ),
              maxLines: 3,
              keyboardType: TextInputType.text,
              controller: _descController,
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                Checkbox(
                  value: _isAvailable, 
                  onChanged: (etatCheck){
                    
                    setState(() {
                      _isAvailable=etatCheck!;
                    },);
                    
                  },
                ),
                const Text("Le produit est-il en stock?")
            ],),
            SizedBox(height: 20,),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _add, 
                    icon : Icon(Icons.add_box_rounded),
                    label: const Text("Ajouter")
                  ),
                ),
                SizedBox(width: 20,),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _clear, 
                    icon : Icon(Icons.clear_all_sharp),
                    label: const Text("Annuler")
                  ),
                ),
              ],
            ),
           // Text(message)
            InkWell(
                  splashColor: Colors.cyan.withAlpha(50),
                  onDoubleTap: (){
                   // setState(() {
                     // message="double tap";
                   // });
                  },
                  child: Text(message)
              )
          ],
        ),
      )
    );
  }
}