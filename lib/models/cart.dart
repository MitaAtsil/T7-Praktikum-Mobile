import 'package:flutter/material.dart';
import 'package:tugas7/models/product.dart';

class Cart extends ChangeNotifier {
  final List<Product> _items = [];
  List<Product> get items => _items;
  int get totalItem => _items.length;

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product);
    notifyListeners();
  }
}