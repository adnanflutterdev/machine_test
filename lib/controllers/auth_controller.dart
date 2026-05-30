import 'package:get/get.dart';

class AuthController extends GetxController {
  RxBool isAuthenticating = false.obs;

  void startAuthentication() {
    isAuthenticating.value = true;
  }

  void stopAuthentication() {
    isAuthenticating.value = false;
  }
}
