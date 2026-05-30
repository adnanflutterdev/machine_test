import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:machine_test/controllers/auth_controller.dart';
import 'package:machine_test/services/auth_service.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    void googleSignin() async {
      authController.startAuthentication();
      await AuthService().signInWithGoogle();
      authController.stopAuthentication();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Fake Store API',
          style: TextStyle(fontWeight: .bold),
        ),
      ),
      backgroundColor: Colors.purpleAccent.withValues(alpha: 0.05),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              const Spacer(),
              Image.asset('assets/images/intro.png'),
              const Spacer(),
              GestureDetector(
                onTap: googleSignin,
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Image.asset('assets/images/google.png', height: 30),
                      const SizedBox(width: 10),
                      Obx(() {
                        if (authController.isAuthenticating.value) {
                          return const SizedBox(
                            width: 30,
                            height: 30,
                            child: CircularProgressIndicator(),
                          );
                        } else {
                          return const Text(
                            'Continue with Google',
                            style: TextStyle(fontSize: 18, fontWeight: .bold),
                          );
                        }
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
