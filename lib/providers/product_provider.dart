import 'package:flutter/material.dart';

import '../model/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  bool _isOffline = false;
  String? _error;

  ProductProvider() {
    loadProducts();
  }

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  bool get isOffline => _isOffline;
  String? get error => _error;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final apiProducts = await ProductService.fetchProducts();
      _products = apiProducts;
      _isOffline = false;
    } catch (e) {
      final cachedProducts = await ProductService.loadCachedProducts();
      _products = cachedProducts;
      _isOffline = true;

      if (_products.isEmpty) {
        _error = "لا يوجد إنترنت ولا توجد بيانات محفوظة";
      }
    }

    _isLoading = false;
    notifyListeners();
  }
}