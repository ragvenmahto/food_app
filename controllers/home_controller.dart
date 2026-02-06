import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class HomeController extends GetxController {
  var items = <ProductModel>[].obs;
  var isLoading = true.obs;

  final apiUrl = "https://dummyjson.com/products";

  @override
  void onInit() {
    fetchItems();
    super.onInit();
  }

  Future<void> fetchItems() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        items.value = (data["products"] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      print("ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
