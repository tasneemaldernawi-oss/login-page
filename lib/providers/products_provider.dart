import 'package:flutter/foundation.dart';
import 'package:statless/models/product.dart';
import 'package:statless/services/product_api.dart';

class ProductsProvider extends ChangeNotifier {
  //for the home page
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  //for the details page
  Product? _selectedProduct;
  String? _detailsError;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Product? get selectedProduct => _selectedProduct;
  String? get detailsError => _detailsError;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners(); //show the spinner

    try {
      _products = await ProductApi.fetchProducts();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'errors.unknown';
    }

    _isLoading = false;
    notifyListeners(); //show the products or the error
  }

  Future<void> loadProduct(int id) async {
    _selectedProduct = null;
    _detailsError = null;
    notifyListeners(); //show the spinner

    try {
      _selectedProduct = await ProductApi.fetchProduct(id);
    } on ApiException catch (e) {
      _detailsError = e.message;
    } catch (e) {
      _detailsError = 'errors.unknown';
    }

    notifyListeners(); //show the product or the error
  }
}