import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:machine_test/controllers/cart_controller.dart';
import 'package:machine_test/model/cart_item.dart';

class CartTab extends StatelessWidget {
  CartTab({super.key});

  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (cartController.items.isEmpty) {
          return const Center(child: Text('Cart is empty'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartController.items.length,
                itemBuilder: (context, index) {
                  final item = cartController.items[index];

                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        _buildImage(item),
                        const SizedBox(width: 20),
                        _buildCartContent(item),
                        _buildActions(item),
                      ],
                    ),
                  );
                },
              ),
            ),

            _buildTotal(),
          ],
        );
      }),
    );
  }

  Widget _buildImage(CartItem item) {
    return SizedBox(width: 60, child: Image.network(item.product.image));
  }

  Widget _buildCartContent(CartItem item) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.product.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text('\$${item.product.price}'),

          Text('Subtotal: \$${item.subtotal.toStringAsFixed(2)}'),
        ],
      ),
    );
  }

  Widget _buildActions(CartItem item) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  cartController.decrementQuantity(item.product.id);
                },
                icon: const Icon(Icons.remove),
              ),

              Text(item.quantity.toString()),

              IconButton(
                onPressed: () {
                  cartController.incrementQuantity(item.product.id);
                },
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          IconButton(
            onPressed: () {
              cartController.removeItem(item.product.id);
            },
            icon: const Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _buildTotal() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 5, color: Colors.black12)],
      ),
      child: Row(
        children: [
          const Text(
            'Total',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const Spacer(),

          Text(
            '\$${cartController.total.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 24,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
