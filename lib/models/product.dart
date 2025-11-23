import 'package:flutter/material.dart';
class Product {
  String? nama;
  Product(this.nama); //constractor pembuatan objek
}

class Keranjang extends ChangeNotifier{
  List<Product> _items = []; // garis bawah adalah private

  List<Product> get items => _items;
  void add(Product p){ //fungsi untuk menerima sebuah data produk
    _items.add(p);
    notifyListeners();
  }

  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }

}