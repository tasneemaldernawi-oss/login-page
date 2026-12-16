import 'package:flutter/material.dart';
import 'package:statless/data/products.dart';


class ProductsProvider extends ChangeNotifier {
  final List<Product> _items = products;
  List<Product> get items => List.unmodifiable(_items);
}