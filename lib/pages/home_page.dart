import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:statless/widgets/product_card.dart';
import 'package:statless/data/products.dart';
import 'package:statless/pages/product_details.dart';
import 'package:statless/pages/settings_page.dart';


class HomePage extends StatelessWidget{
  const HomePage({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('home.title')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage(onThemeChanged: onThemeChanged),),);
            },
            )
        ],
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

        //flutter calls for each card / index is the card number
        itemBuilder: (context, index){
          final product = products[index];

          return GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductDetailsPage(product: product),),);
            },
            child: ProductCard(
              title: product.title,
              description: product.description,
              price: product.price,
              imageUrl: product.imageUrl,),
          );
        },
        ),

    );
  }
}