import 'package:get/get.dart';

class ProductQueryController extends GetxController {
  RxString searchQuery = ''.obs;

  void updateQuery(String newQuery) {
    searchQuery.value = newQuery;
  }
}
