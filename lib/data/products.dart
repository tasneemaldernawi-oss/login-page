import 'package:flutter/material.dart';

class Product {

  final String title;
  final String description;
  final double price;
  final String imageUrl;

  const Product({
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

}

const products = [
  Product(
    title: 'Amber & Oud',
    description: 'Woody · 220 g',
    price: 65,
    imageUrl: 'assets/images/candle_1.jpg',
  ),
  Product(
    title: 'Rose Garden',
    description: 'Floral · 180 g',
    price: 55,
    imageUrl: 'assets/images/candle_2.jpg',
  ),
  Product(
    title: 'Fresh Linen',
    description: 'Fresh · 180 g',
    price: 48,
    imageUrl: 'assets/images/candle_3.jpg',
  ),
  Product(
    title: 'Vanilla Bean',
    description: 'Sweet · 220 g',
    price: 45,
    imageUrl: 'assets/images/candle_4.jpg',
  ),
  Product(
    title: 'Sandalwood',
    description: 'Woody · 300 g',
    price: 72,
    imageUrl: 'assets/images/candle_5.jpg',
  ),
  Product(
    title: 'Citrus Grove',
    description: 'Fresh · 180 g',
    price: 42,
    imageUrl: 'assets/images/candle_6.jpg',
  ),
];

