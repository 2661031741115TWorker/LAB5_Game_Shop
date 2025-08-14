import 'package:flutter/material.dart';
import '../models/game_model.dart';

class CartProvider with ChangeNotifier {
  final List<Game> _items = [];

  List<Game> get items {
    return [..._items];
  }

  int get itemCount {
    return _items.length;
  }

  double get totalAmount {
    var total = 0.0;
    for (var item in _items) {
      total += item.price;
    }
    return total;
  }

  void addItem(Game game) {
    _items.add(game);
    notifyListeners(); // แจ้ง Widget ที่กำลังฟังอยู่ให้ rebuild
  }

  void removeItem(String gameId) {
    _items.removeWhere((item) => item.id == gameId);
    notifyListeners(); // แจ้ง Widget ที่กำลังฟังอยู่ให้ rebuild
  }

  void clearCart() {
    _items.clear();
    notifyListeners(); // แจ้ง Widget ที่กำลังฟังอยู่ให้ rebuild
  }
}