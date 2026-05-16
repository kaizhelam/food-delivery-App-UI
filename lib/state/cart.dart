import 'package:flutter/foundation.dart';

import '../models/food.dart';

/// Holds the user's cart and notifies listeners on every change so the
/// floating cart badge and checkout sheet animate in sync.
class CartModel extends ChangeNotifier {
  final Map<String, int> _quantities = {};

  Map<String, int> get quantities => Map.unmodifiable(_quantities);

  int get itemCount => _quantities.values.fold(0, (sum, qty) => sum + qty);

  bool get isEmpty => _quantities.isEmpty;

  double get subtotal {
    double total = 0;
    for (final entry in _quantities.entries) {
      final food = kMenu.firstWhere((f) => f.id == entry.key);
      total += food.price * entry.value;
    }
    return total;
  }

  double get deliveryFee => isEmpty ? 0 : 2.50;

  double get total => subtotal + deliveryFee;

  int quantityOf(String foodId) => _quantities[foodId] ?? 0;

  void add(Food food, [int amount = 1]) {
    _quantities.update(food.id, (qty) => qty + amount, ifAbsent: () => amount);
    notifyListeners();
  }

  void remove(Food food) {
    if (!_quantities.containsKey(food.id)) return;
    final next = _quantities[food.id]! - 1;
    if (next <= 0) {
      _quantities.remove(food.id);
    } else {
      _quantities[food.id] = next;
    }
    notifyListeners();
  }

  void clear() {
    _quantities.clear();
    notifyListeners();
  }
}
