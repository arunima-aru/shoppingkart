import 'package:shopping_cart/model/product_list_model.dart';

import '../services/api_service.dart';

class ProductRepository {
  final ApiService _api;

  ProductRepository(this._api);
  Future<List<Product>> fetchProducts()async{
    final data = await _api.get("https://fakestoreapi.com/products");
    return (data as List).map((e) => Product.fromJson(e)).toList();
  }
}