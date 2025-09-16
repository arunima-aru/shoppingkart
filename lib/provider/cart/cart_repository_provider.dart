import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/repositories/cart_repository.dart';
import '../../model/cart_item_detail.dart';

import '../../viewmodels/cart_view_model.dart';

//final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final cartViewModelProvider = StateNotifierProvider<CartViewModel, List<CartItemDetail>>((ref) {
  final repo = CartRepository();
  return CartViewModel(repo);
});
// Define the StateProvider for checkbox

final selectedItemsProvider = StateNotifierProvider<SelectedItemsNotifier, Set<String>>((ref) {
  return SelectedItemsNotifier();
});

class SelectedItemsNotifier extends StateNotifier<Set<String>> {
  SelectedItemsNotifier() : super({});

//toggles between if already selected or if selected removes
  void toggle(String key) {
  if (state.contains(key)) {
    final updated = Set<String>.from(state);
    updated.remove(key);
    state = updated;
  } else {
    final updated = Set<String>.from(state);
    updated.add(key);
    state = updated;
  }



  }



  bool isSelected(String key) => state.contains(key);

  void clear() => state = {};
}
