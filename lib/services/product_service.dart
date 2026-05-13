import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../model/product.dart';

class ProductService {
  static const String apiUrl =
      "https://dummyjson.com/products/category/fragrances";

  static const String cacheKey = "cached_products";

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode != 200) {
      throw Exception("فشل تحميل المنتجات");
    }

    final data = jsonDecode(response.body);
    final List list = data["products"];

    final products = list.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;

      final category = index.isEven ? "عطور نسائية" : "عطور رجالية";

      return Product.fromJson(
        item,
        fallbackCategory: category,
      );
    }).toList();

    await saveProducts(products);

    return products;
  }

  static Future<void> saveProducts(List<Product> products) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = products.map((product) {
      return product.toJson();
    }).toList();

    await prefs.setString(cacheKey, jsonEncode(jsonList));
  }

  static Future<List<Product>> loadCachedProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedData = prefs.getString(cacheKey);

    if (cachedData == null) {
      return [];
    }

    final List list = jsonDecode(cachedData);

    return list.map((item) {
      return Product.fromJson(item);
    }).toList();
  }
}