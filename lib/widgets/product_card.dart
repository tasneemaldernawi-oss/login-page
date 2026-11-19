import 'package:flutter/material.dart';
import 'package:statless/theme/app_theme.dart';



class ProductCard extends StatelessWidget{

  final String title;
  final String description;
  final double price;
  final String imageUrl;

  const ProductCard ({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              imageUrl,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                const Center(child: Icon(Icons.broken_image)),
            ),

            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textPrimary,
                ),
                ),
            
            ),

            Padding(
              padding: EdgeInsets.all(8),
              child: Text('\$$price',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary
                ),
              ),
              
              ),

            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                description,
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.textSecondary
                ),
                
                ),
              
              ),



            
        ],
      ),
    );
    
  }

}