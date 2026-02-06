import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../product_detail_page.dart';

class SearchPage extends StatelessWidget {
  final controller = Get.put(ProductController());
  final RxBool isSearching = false.obs; // <-- controls search mode

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Obx(() => isSearching.value
            ? TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Search...",
            border: InputBorder.none,
          ),
          onChanged: (value) => controller.searchText.value = value,
          onSubmitted: (_) => controller.searchProduct(),
        )
            : const Text("Search Products")),
        actions: [
          Obx(() => isSearching.value
              ? IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              isSearching.value = false;
              controller.products.clear();  // Clear results
            },
          )
              : IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              isSearching.value = true;
            },
          )),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!isSearching.value && controller.products.isEmpty) {
            return const Center(child: Text("Search Items here... 🔎"));
          }

          if (controller.products.isEmpty) {
            return const Center(child: Text("No products found"));
          }

          return ListView.builder(
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              final product = controller.products[index];
              return ListTile(
                leading: Image.network(product.thumbnail, width: 50),
                title: Text(product.title),
                subtitle: Text("\$${product.price}"),
                onTap: () => Get.to(() => ProductDetailPage(product: product)),
              );
            },
          );
        }),
      ),
    );
  }
}
