import 'package:get/get.dart';

class SignUpController extends GetxController {
  final firstNameController = ''.obs;
  final lastNameController = ''.obs;
  final emailController = ''.obs;
  final passwordController = ''.obs;
  final isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void signUp() {
    // Implement sign up logic
    print("Sign up with ${firstNameController.value}, ${lastNameController.value}, ${emailController.value}");
  }

  void socialSignUp(String provider) {
    print("Sign up with $provider");
  }
}
