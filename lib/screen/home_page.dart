import 'package:ecommerce/controller/product_controller.dart';
import 'package:ecommerce/screen/product_cart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/cart_icon_with_badge.dart';

class HomePage extends StatelessWidget {
  final controller = Get.put(ProductController());
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Light background for modern feel
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        return RefreshIndicator(
          onRefresh: () async => controller.fetchProducts(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                snap: true,
                backgroundColor: Colors.white,
                elevation: 0,
                centerTitle: false,
                title: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    "Discover",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: CartIconWithBadge(),
                  ),
                ],
              ),

              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.65, // Adjust based on your image size
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return ProductCart(product: controller.product[index]);
                  }, childCount: controller.product.length),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
