import 'package:get/get.dart';
import 'package:machine_test/model/product.dart';
import 'package:machine_test/services/product_service.dart';

class ProductController extends GetxController {
  RxBool isLoading = true.obs;
  RxList<Product> products = <Product>[].obs;
  RxList<String> categories = <String>[].obs;
  RxString currentCategory = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    products.value = await ProductService.fetchAllProducts();
    for (Product p in products) {
      if (!categories.contains(p.category)) {
        categories.add(p.category);
      }
    }
    isLoading.value = false;
  }

  void changeCategory(String newCategory) {
    currentCategory.value = newCategory;
  }
}
