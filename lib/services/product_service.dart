import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:machine_test/model/product.dart';

class ProductService {
  static final String _baseUrl = 'https://fakestoreapi.com';

  static Future<List<Product>> fetchAllProducts() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/products'));

      if (response.statusCode == 200) {
        List json = jsonDecode(response.body);

        List<Product> products = json
            .map((e) => Product.fromJson(e as Map<String, dynamic>))
            .toList();

        return products;
      }

      return [];
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return [];
    }
  }
}
