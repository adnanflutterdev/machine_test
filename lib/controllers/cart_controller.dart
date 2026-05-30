import 'package:get/get.dart';
import 'package:machine_test/model/cart_item.dart';
import 'package:machine_test/model/product.dart';

class CartController extends GetxController {
  final RxList<CartItem> items = <CartItem>[].obs;

  void addToCart(Product product) {
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      items[index].quantity++;
      items.refresh();
    } else {
      items.add(CartItem(product: product));
    }

    Get.snackbar(
      'Product added to cart',
      product.title,
      snackPosition: .BOTTOM,
    );
  }

  void incrementQuantity(int productId) {
    final item = items.firstWhere((item) => item.product.id == productId);

    item.quantity++;
    items.refresh();
  }

  void decrementQuantity(int productId) {
    final item = items.firstWhere((item) => item.product.id == productId);

    if (item.quantity > 1) {
      item.quantity--;
      items.refresh();
    }
  }

  void removeItem(int productId) {
    items.removeWhere((item) => item.product.id == productId);
  }

  double get total => items.fold(0, (sum, item) => sum + item.subtotal);
}
