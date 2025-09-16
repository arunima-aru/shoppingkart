import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/model/cart_item_detail.dart';

import '../provider/cart/cart_repository_provider.dart';
import '../repositories/cart_repository.dart';

class CartViewModel extends StateNotifier<List<CartItemDetail>> {
  final CartRepository _repository;
  CartViewModel(this._repository, ):super(_repository.getCartItems());
void addItem(CartItemDetail item){
  _repository.addItem(item);
  state = _repository.getCartItems();
}
void removeItem(int productId,String color,String size){
  _repository.removeItem(productId, color, size);
  state = _repository.getCartItems();
}
void updateQuantity (int productId , String color,String size, int quantity){
  _repository.updateQuantity(productId, color, size, quantity);
  state = _repository.getCartItems();
}
void clearCart(){
  _repository.clearCart();
  state = _repository.getCartItems();
}
double get total => _repository.getTotal();

}
