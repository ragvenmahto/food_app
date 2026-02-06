import 'package:get/get.dart';
import '../models/product_model.dart';
import '../repository/product_repository.dart';

class ProductController extends GetxController {
  final repo = ProductRepository();

  var searchText = "".obs;
  var products = <ProductModel>[].obs;
  var isLoading = false.obs;

  searchProduct() async {
    if (searchText.isEmpty) return;
    try {
      isLoading(true);
      products.value = await repo.searchProducts(searchText.value);
    } finally {
      isLoading(false);
    }
  }
}
