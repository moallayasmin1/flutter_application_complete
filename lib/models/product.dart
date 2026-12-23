class Product {
  String name;
  String description;
  double price;
  String? imageUrl;
  bool stockState;
  Product({
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    this.stockState=true
  });
  static List<Product> All_PRODUCTS=[
    Product(
      name:"Ordinateur Portable Asus", 
      price:1900.500,
      description:"Écran 15.6'' Full HD (1920 x 1080), 60Hz - Processeur Intel Core i3-1315U, (jusqu'à 4.5 GHz, 10 Mo de mémoire cache) - Mémoire 8 Go DDR4 - Disque SSD M.2 NVMe 512 Go - Carte graphique Intel UHD Graphics - Caméra HD 720p Avec cache de confidentialité - Wi-Fi 6E ", 
      imageUrl:"assets/images/ordinateur.jpg"
    ),
    Product(
      name:"Tablette HUAWEI", 
      price:649.000,
      description:"Écran 11'' TFT LCD Full HD+ (1920 × 1200 px), IPS - Processeur: Octa-core, (4 × Cortex-A73 à 2,0 GHz + 4 × Cortex-A53 à 1,7 GHz) - Processeur graphique: G51 MP4 à 1,0 GHz - RAM: 4 Go - Mémoire: 128 Go - Caméra arrière: 8 MP (ouverture f/2.0, AF) - Caméra frontale: 5 MP (ouverture f/2,2, distance focale fixe) - Connectivite: Wi-Fi, Bluetooth 5.1", 
      imageUrl:"assets/images/tablette.jpg",
    ),
    Product(
      name:"Smartphone Infinix SMART 10", 
      price:265.000,
      description:"Double SIM - Écran LCD IPS 6.67'' (720 x 1600 px), 120 Hz - Processeur Unisoc T7250 (12 nm), Octa-core (2x1,8 GHz Cortex-A75 et 6x1,6 GHz Cortex-A55) - GPU : Mali-G57 MP1 - RAM 3 Go - Stockage : 64 Go - Caméra Arrière : 8 MP, f/2.0, (grand angle) - Caméra Avant : 8 MP", 
      imageUrl:"assets/images/smart_phone.jpg",
     ),
    Product(
      name:"product1", 
      price:10.1,
      description: "sssss", 
      stockState: false
    ),
    Product(
      name:"product1", 
      price:10.1,description:
      "sssss", 
      stockState: false
    ),Product(
      name:"product1", 
      price:10.1,description:
      "sssss", 
      stockState: false
    ),Product(
      name:"product1", 
      price:10.1,description:
      "sssss", 
      stockState: false
    ),Product(
      name:"product1", 
      price:10.1,description:
      "sssss", 
      stockState: false
    ),
  ];
}