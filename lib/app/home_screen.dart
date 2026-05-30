import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:machine_test/controllers/tabs_controller.dart';
import 'package:machine_test/views/tabs/cart_tab.dart';
import 'package:machine_test/views/tabs/shop_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> tabData = [
    {'icon': Icons.shopping_bag, 'label': 'Shop'},
    {'icon': Icons.shopping_cart, 'label': 'Cart'},
  ];
  TabsController tabsController = Get.put(TabsController());
  List<Widget> tabs = [const ShopTab(), CartTab()];
  PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            tabsController.tabIndex.value == 0 ? 'Shop' : 'Shopping Cart',
            style: const TextStyle(fontWeight: .bold),
          ),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: const Icon(Icons.logout, color: Colors.red),
          ),
        ],
      ),
      backgroundColor: Colors.purpleAccent.withValues(alpha: 0.05),
      body: SafeArea(
        child: Obx(() {
          return Column(
            children: [
              Expanded(
                child: PageView.builder(
                  itemCount: tabs.length,
                  controller: pageController,
                  onPageChanged: (value) {
                    tabsController.changeTab(value);
                  },
                  itemBuilder: (context, index) {
                    return tabs[index];
                  },
                ),
              ),
              Row(
                children: List.generate(tabData.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                    child: Container(
                      color: tabsController.tabIndex.value == index
                          ? Colors.white
                          : Colors.transparent,
                      height: 60,
                      width: width / 2,
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          Icon(
                            tabData[index]['icon'],
                            color: tabsController.tabIndex.value == index
                                ? Colors.purpleAccent
                                : Colors.black,
                          ),
                          Text(
                            tabData[index]['label'],
                            style: TextStyle(
                              fontSize: 12,
                              color: tabsController.tabIndex.value == index
                                  ? Colors.purpleAccent
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        }),
      ),
    );
  }
}
