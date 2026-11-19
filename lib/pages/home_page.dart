import 'package:flutter/material.dart';
import 'package:statless/widgets/product_card.dart';


class HomePage extends StatelessWidget{
  HomePage({super.key});

  //list of the products

final List<Map<String, dynamic>> products = [
  {
    'title': 'Amber & Oud',
    'description': 'Woody · 220 g',
    'price': 65,
    'imageUrl': 'assets/images/candle_1.jpg',
  },
  {
    'title': 'Rose Garden',
    'description': 'Floral · 180 g',
    'price': 55 ,
    'imageUrl': 'assets/images/candle_2.jpg',
  },
  {
    'title': 'Fresh Linen',
    'description': 'Fresh · 180 g',
    'price': 48,
    'imageUrl': 'assets/images/candle_3.jpg',
  },
  {
    'title': 'Vanilla Bean',
    'description': 'Sweet · 220 g',
    'price': 45 ,
    'imageUrl': 'assets/images/candle_4.jpg',
  },
  {
    'title': 'Sandalwood',
    'description': 'Woody · 300 g',
    'price': 72 ,
    'imageUrl': 'assets/images/candle_5.jpg',
  },
  {
    'title': 'Citrus Grove',
    'description': 'Fresh · 180 g',
    'price': 42,
    'imageUrl': 'assets/images/candle_6.jpg',
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),

        //number of items to build

        itemCount: products.length,

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.65,
          
        ),

        itemBuilder: (context, index){
          final product = products[index];
          return ProductCard(
            title: product['title'], 
            description: product['description'], 
            price: product['price'], 
            imageUrl: product['imageUrl'],);
        }
        ),

    );
  }
}