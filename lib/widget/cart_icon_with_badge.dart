import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/product_controller.dart';
import '../screen/cart_screen.dart';

class CartIconWithBadge extends StatelessWidget {
  CartIconWithBadge({super.key});
  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.only(right: 30,top: 10),
        child: Align(
          alignment: AlignmentGeometry.topRight,
          child: badges.Badge(

            showBadge: controller.cart.isNotEmpty,
            badgeContent: Text(
              controller.cart.length.toString(),
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
            child: GestureDetector(
                onTap: ()=> Get.to(() => CartScreen()),
                child: Container(
                  padding: EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black
                  ),
                  child: Icon(Icons.shopping_cart,color: Colors.white,),
                )),
            ),
        ),
      ),

    );
  }
}
