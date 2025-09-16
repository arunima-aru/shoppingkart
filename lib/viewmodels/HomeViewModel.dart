import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/repositories/product_repository.dart';

import '../model/product_list_model.dart';

class ProductViewmodel extends StateNotifier<AsyncValue<List<Product>>> {
  final ProductRepository _repository;
  ProductViewmodel(this._repository) : super(const AsyncValue.loading()) {
    loadProducts();
  }
  Future<void> loadProducts() async {
    try {
      final products = await _repository.fetchProducts();
      state = AsyncValue.data(products);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
