import 'package:ecommerce/model/product_model.dart';
import 'package:ecommerce/screen/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ProductCart extends StatelessWidget {
  final ProductModel product ;
  const ProductCart({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          Get.to(() => ProductDetailScreen(product: product));
        },
        child: Column(
          children: [
            Image.network(product.image, height: 100),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
            ),
            Text("₹ ${product.price}")
          ],
        ),
      ),
    );
  }
}
