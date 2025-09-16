import 'package:shopping_cart/model/cart_item_detail.dart';

class CartRepository {
  final List<CartItemDetail> _cartItems = [];
  List<CartItemDetail> getCartItems() => List.unmodifiable(_cartItems);
  void addItem(CartItemDetail item) {
    final index = _cartItems.indexWhere(
      (i) =>
          i.productId == item.productId &&
          i.color == item.color &&
          i.size == item.size,
    );
    if (index != -1) {
      _cartItems[index] = _cartItems[index].copyWith(
        quantity: _cartItems[index].quantity + item.quantity,
      );
    } else {
      _cartItems.add(item);
    }
  }

  void removeItem(int productId, String color, String size) {
    _cartItems.removeWhere(
      (item) =>
          item.productId == productId &&
          item.color == color &&
          item.size == size,
    );
  }

  void updateQuantity(int productId, String color, String size, int quantity) {
    final index = _cartItems.indexWhere(
      (i) => i.productId == productId && i.color == color && i.size == size,
    );

    if (index != -1) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
    }
  }

  void clearCart() => _cartItems.clear();

  double getTotal() =>
      _cartItems.fold(0, (sum, item) => sum + item.price * item.quantity);
}
