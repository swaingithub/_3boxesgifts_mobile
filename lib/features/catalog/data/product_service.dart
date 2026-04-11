import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/models/product.dart';

class ProductService {
  static const String baseUrl = 'http://10.0.2.2:3000'; // Match AuthService baseUrl

  static Future<List<Product>> getAllProducts() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/get-products'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  static Future<List<Product>> getCollection({String? collectionId, String? handle}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/get-collection'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          if (collectionId != null) 'collectionId': collectionId,
          if (handle != null) 'handle': handle,
        }),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load collection');
      }
    } catch (e) {
      print('Error fetching collection: $e');
      return [];
    }
  }

  static Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/search-products'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'query': query}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search products');
      }
    } catch (e) {
      print('Error searching products: $e');
      return [];
    }
  }

  static Future<List<Map<String, dynamic>>> getCollections() async {

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/get-collections'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to load collections');
      }
    } catch (e) {
      print('Error fetching collections: $e');
      return [];
    }
  }
}

