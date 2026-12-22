import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:statless/models/product.dart';

//our own error class, the message is a key from our translation files
class ApiException implements Exception {
  ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ProductApi {
  static const String _url = 'https://dummyjson.com/products';

  //all the products, for the home page
  static Future<List<Product>> fetchProducts() async {
    //the API sends a map, the list is inside "products"
    //_get decodes the JSON txt with json decode
    final data = await _get(_url);
    //list of maps, each map is a product
    final productsJson = data['products'] as List;
    return productsJson.map((item) => Product.fromJson(item)).toList();
  }

  //one product by its id, for the details page
  static Future<Product> fetchProduct(int id) async {
    final data = await _get('$_url/$id');
    return Product.fromJson(data);
  }

  //sends the GET request and checks for errors, used by both methods above
  static Future<Map<String, dynamic>> _get(String url) async {
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw ApiException('errors.server');
      }
      return jsonDecode(response.body) as Map<String, dynamic>;
      
    } on TimeoutException {
      throw ApiException('errors.timeout');
    } on SocketException {
      throw ApiException('errors.no_internet');
    } on http.ClientException {
      throw ApiException('errors.server');
    }
  }
}
