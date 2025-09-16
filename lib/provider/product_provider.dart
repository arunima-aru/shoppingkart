import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/repositories/product_repository.dart';
import 'package:shopping_cart/services/api_service.dart';

import '../model/product_list_model.dart';


///  Provide the api service
final apiSeviceProvider = Provider<ApiService>((ref){
return ApiService();
});

/// Provide the productRepository using apiservice
final productRepositoryProvider = Provider<ProductRepository>((ref){
  final api = ref.read(apiSeviceProvider);
  return ProductRepository(api);
});

///Provide the product list using ProductRepository
final productListProvider = FutureProvider<List<Product>>((ref) async {
  final repo = ref.read(productRepositoryProvider);
  return repo.fetchProducts();
});