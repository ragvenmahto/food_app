import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductRepository {
  Future<List<ProductModel>> searchProducts(String query) async {
    final url = Uri.parse("https://dummyjson.com/products/search?q=$query");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      List data = body["products"];
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch products");
    }
  }
}
