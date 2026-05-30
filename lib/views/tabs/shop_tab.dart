import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:machine_test/controllers/product_controller.dart';
import 'package:machine_test/controllers/search_controller.dart';
import 'package:machine_test/model/product.dart';
import 'package:machine_test/views/products/product_detail_page.dart';

class ShopTab extends StatelessWidget {
  const ShopTab({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    ProductQueryController queryController = Get.put(ProductQueryController());
    ProductController productsController = Get.put(
      ProductController(),
      permanent: true,
    );

    void openMenu(TapDownDetails details, ProductController productController) {
      final position = details.globalPosition;
      final categories = productController.categories;
      showMenu(
        context: context,
        position: RelativeRect.fromLTRB(position.dx, position.dy, 20, 0),
        items: [
          PopupMenuItem(
            value: 'All',
            child: const Text('All'),
            onTap: () {
              productController.changeCategory('All');
            },
          ),
          ...List.generate(categories.length, (index) {
            return PopupMenuItem(
              value: categories[index],
              child: Text(categories[index]),
              onTap: () {
                productController.changeCategory(categories[index]);
              },
            );
          }),
        ],
      );
    }

    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(10),
          child: Obx(() {
            return Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      hintText: 'Search by title and description',
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: queryController.searchQuery.value.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                searchController.clear();
                              },
                              icon: const Icon(Icons.close),
                            )
                          : null,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          color: Colors.purpleAccent.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    onChanged: (value) {
                      queryController.updateQuery(value);
                    },
                  ),
                ),
                InkWell(
                  onTapDown: (details) {
                    openMenu(details, productsController);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.filter_alt),
                  ),
                ),
              ],
            );
          }),
        ),

        Obx(() {
          if (productsController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          } else {
            List<Product> products = productsController.products;
            List<Product> displayProducts = [];
            String label = 'All Products';

            if (queryController.searchQuery.isNotEmpty) {
              displayProducts = products
                  .where(
                    (p) =>
                        (p.title.toLowerCase().contains(
                          queryController.searchQuery.toLowerCase(),
                        ) ||
                        p.description.toLowerCase().contains(
                          queryController.searchQuery.toLowerCase(),
                        )),
                  )
                  .toList();
            } else {
              displayProducts = products;
            }

            if (productsController.currentCategory.value != 'All') {
              displayProducts = displayProducts
                  .where(
                    (p) =>
                        p.category == productsController.currentCategory.value,
                  )
                  .toList();
            } else {
              displayProducts = displayProducts;
            }
            return Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(15),
                      itemCount: displayProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.75,
                          ),
                      itemBuilder: (context, index) {
                        Product product = displayProducts[index];
                        return GestureDetector(
                          onTap: () {
                            Get.to(ProductDetailPage(product: product));
                          },
                          child: _buildProduct(product),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }
        }),
      ],
    );
  }

  Widget _buildProduct(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          const BoxShadow(
            offset: Offset(1, 1),
            blurRadius: 5,
            color: Color.fromARGB(221, 125, 125, 125),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 5,
            left: 5,
            right: 5,
            child: CachedNetworkImage(imageUrl: product.image, fit: .cover),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, -1),
                    blurRadius: 2,
                    color: Color.fromARGB(221, 125, 125, 125),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(product.title, maxLines: 2, overflow: .ellipsis),
                  Text(
                    '\$${product.price}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 5,
            right: 5,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xff424242),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                '⭐ ${product.rating?.rate ?? 0}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.yellow,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
