import 'package:flutter/foundation.dart';
import 'package:statless/models/product.dart';
import 'package:statless/services/product_api.dart';

class ProductsProvider extends ChangeNotifier {
  //the list, for the home page
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => List.unmodifiable(_products);
  bool get isLoading => _isLoading;
  String? get error => _error;

  //the tapped product, for the details page
  int? _selectedId;
  Product? _selectedProduct;
  String? _detailsError;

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
    _selectedId = id;
    _selectedProduct = null; //forget the last product
    _detailsError = null;
    notifyListeners(); //show the spinner

    Product? product;
    String? error;
    try {
      product = await ProductApi.fetchProduct(id);
    } on ApiException catch (e) {
      error = e.message;
    } catch (e) {
      error = 'errors.unknown';
    }

    //the user opened another product while we waited, so ignore this answer
    if (id != _selectedId) return;

    _selectedProduct = product;
    _detailsError = error;
    notifyListeners(); //show the product or the error
  }
}
