import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      "product": product.toJson(),
      "quantity": quantity,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json["product"]),
      quantity: json["quantity"],
    );
  }
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  CartProvider() {
    loadCart();
  }

  List<CartItem> get items => _items;

  int get count {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return _items.fold(
      0,
      (sum, item) => sum + item.product.price * item.quantity,
    );
  }

  double get shipping {
    return _items.isEmpty ? 0 : 10;
  }

  double get total {
    return subtotal + shipping;
  }

  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = _items.map((item) => item.toJson()).toList();

    await prefs.setString("cart_items", jsonEncode(jsonList));
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("cart_items");

    if (data == null) return;

    final List list = jsonDecode(data);

    _items.clear();
    _items.addAll(
      list.map((item) => CartItem.fromJson(item)).toList(),
    );

    notifyListeners();
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final index = _items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }

    await saveCart();
    notifyListeners();
  }

  Future<void> increase(Product product) async {
    final item = _items.firstWhere((item) => item.product.id == product.id);
    item.quantity++;

    await saveCart();
    notifyListeners();
  }

  Future<void> decrease(Product product) async {
    final item = _items.firstWhere((item) => item.product.id == product.id);

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }

    await saveCart();
    notifyListeners();
  }

  Future<void> remove(Product product) async {
    _items.removeWhere((item) => item.product.id == product.id);

    await saveCart();
    notifyListeners();
  }

  Future<void> clear() async {
    _items.clear();

    await saveCart();
    notifyListeners();
  }
}