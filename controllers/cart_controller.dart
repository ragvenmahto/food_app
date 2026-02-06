import 'package:get/get.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <ProductModel>[].obs;

  void addToCart(ProductModel product) {
    final index = cartItems.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      cartItems[index].quantity++;
    } else {
      product.quantity = 1;
      cartItems.add(product);
    }
  }

  void increaseQty(ProductModel product) {
    product.quantity++;
    cartItems.refresh();
  }

  void decreaseQty(ProductModel product) {
    if (product.quantity > 1) {
      product.quantity--;
    } else {
      cartItems.remove(product);
    }
    cartItems.refresh();
  }

  double get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
}
