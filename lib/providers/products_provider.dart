import 'package:flutter/foundation.dart';
import 'package:statless/models/product.dart';
import 'package:statless/services/product_api.dart';

class ProductsProvider extends ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => List.unmodifiable(_products);
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners(); //show the spinner

    try {
      _products = await ProductApi.fetchProducts();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners(); //show the products or the error
  }
}
