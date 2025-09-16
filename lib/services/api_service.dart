import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/product_list_model.dart';


class ApiService {
  // Future<List<Product>> fetchProducts() async {
  //   final response = await http.get(Uri.parse('https://fakestoreapi.com/products'));

  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = json.decode(response.body);
  //     return data.map((json) => Product.fromJson(json)).toList();
  //   } else {
  //     throw Exception('Failed to load products');
  //   }
  // }
  Future<dynamic>get(String url) async{
    final response = await http.get(Uri.parse(url));
    if(response.statusCode == 200){
      return json.decode(response.body);
    }
    else{
      throw Exception("Get Faled : ${response.statusCode}");
    }
  }

  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );
    if (res.statusCode == 200 || res.statusCode == 201) {
      return json.decode(res.body);
    } else {
      throw Exception('POST failed: ${res.statusCode}');
    }
  }

}