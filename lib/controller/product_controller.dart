import 'package:ecommerce/model/product_model.dart';
import 'package:ecommerce/services/api_services.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final ApiService _apiService = ApiService();
  var product = <ProductModel>[].obs;
  var cart = <ProductModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = "".obs;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      errorMessage("");
      var data = await _apiService.fetchProducts();
      product.assignAll(data);
    } catch (e) {
      errorMessage("Something wrong");
    } finally {
      isLoading(false);
    }
  }

  void addToCart(ProductModel product) {
    cart.add(product);
  }

  double get totalPrice => cart.fold(0, (sum, item) => sum + item.price);
}
