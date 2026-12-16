import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:statless/models/product.dart';

//our own error class, with a message for the user
class ApiException implements Exception {
  ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ProductApi {
  static const String _url = 'https://dummyjson.com/products';

  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await http
          .get(Uri.parse(_url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw ApiException('Server error (${response.statusCode}). Try later.');
      }

      //the API sends a map, the list is inside "products"
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final productsJson = data['products'] as List;
      return productsJson.map((item) => Product.fromJson(item)).toList();
    } on TimeoutException {
      throw ApiException('The server is too slow. Please try again.');
    } on SocketException {
      throw ApiException('No internet connection. Check your Wi-Fi or data.');
    } on http.ClientException {
      throw ApiException('Could not reach the server. Please try again.');
    }
  }
}
