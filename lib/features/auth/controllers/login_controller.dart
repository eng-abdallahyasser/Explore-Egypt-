import 'package:get/get.dart';

class LoginController extends GetxController {
  final emailController = ''.obs;
  final passwordController = ''.obs;
  final isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void login() {
    // Implement login logic
    print("Login with ${emailController.value} and ${passwordController.value}");
  }

  void socialLogin(String provider) {
    print("Login with $provider");
  }
}
