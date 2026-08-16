import 'package:flutter/foundation.dart';
import '../data/mock_data.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, int> _quantities = {}; // productId -> qty

  Map<String, int> get quantities => Map.unmodifiable(_quantities);

  int qtyOf(String productId) => _quantities[productId] ?? 0;

  List<MapEntry<Product, int>> get items {
    return _quantities.entries
        .map((e) => MapEntry(
              MockData.products.firstWhere((p) => p.id == e.key),
              e.value,
            ))
        .toList();
  }

  int get totalItems => _quantities.values.fold(0, (a, b) => a + b);

  double get subtotal {
    double total = 0;
    for (final entry in _quantities.entries) {
      final product = MockData.products.firstWhere((p) => p.id == entry.key);
      total += product.price * entry.value;
    }
    return total;
  }

  static const double deliveryFee = 25.0;
  static const double freeDeliveryThreshold = 299.0;

  double get effectiveDeliveryFee => subtotal >= freeDeliveryThreshold || subtotal == 0 ? 0 : deliveryFee;

  double get grandTotal => subtotal + effectiveDeliveryFee;

  void add(Product product) {
    _quantities[product.id] = (_quantities[product.id] ?? 0) + 1;
    notifyListeners();
  }

  void remove(Product product) {
    final current = _quantities[product.id] ?? 0;
    if (current <= 1) {
      _quantities.remove(product.id);
    } else {
      _quantities[product.id] = current - 1;
    }
    notifyListeners();
  }

  void removeAll(Product product) {
    _quantities.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _quantities.clear();
    notifyListeners();
  }
}
