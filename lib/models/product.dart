// lib/models/product.dart
import 'package:flutter/widgets.dart';

class Product {
  String? nama;
  Product(this.nama);
}

class Keranjang with ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;
  int get jumlah => _items.length;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}
