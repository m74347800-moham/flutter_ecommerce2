import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/product.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Product> _favorites = [];

  FavoriteProvider() {
    loadFavorites();
  }

  List<Product> get favorites => _favorites;

  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }

  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product)) {
      _favorites.removeWhere((item) => item.id == product.id);
    } else {
      _favorites.add(product);
    }

    await saveFavorites();
    notifyListeners();
  }

  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = _favorites.map((product) => product.toJson()).toList();

    await prefs.setString("favorites", jsonEncode(jsonList));
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("favorites");

    if (data == null) return;

    final List list = jsonDecode(data);

    _favorites.clear();
    _favorites.addAll(
      list.map((item) => Product.fromJson(item)).toList(),
    );

    notifyListeners();
  }
}