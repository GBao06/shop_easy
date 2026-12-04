import 'package:flutter/foundation.dart';
import 'package:shop_easy/features/cart/data/model/cart_item.dart';
import 'package:shop_easy/features/product/data/model/product.dart';

class CartController extends ChangeNotifier {
  CartController._();
  static final CartController instance = CartController._();

  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);

  int get totalCount => _items.fold(0, (sum, item) => sum + item.quantity);

  void addItem(Product product, {bool increment = true}) {
    final index = _items.indexWhere((i) => i.id == product.id);
    if (index >= 0) {
      if (increment) _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeItem(int productId) {
    _items.removeWhere((i) => i.id == productId);
    notifyListeners();
  }
}