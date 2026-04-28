import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/routes/app_routes.dart';

class SignUpController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  final isPasswordVisible = false.obs;
  final isLoading = false.obs;
  final message = ''.obs;

  final AuthService _authService = AuthService.to;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> signUp() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();

    // Validation
    if (email.isEmpty || password.isEmpty || firstName.isEmpty || lastName.isEmpty) {
      _showError('Error', 'Please fill all fields');
      message.value = 'Please fill all fields';
      return;
    }

    if (!GetUtils.isEmail(email)) {
      _showError('Invalid Email', 'Please enter a valid email address');
      message.value = 'Please enter a valid email address';
      return;
    }

    if (password.length < 6) {
      _showError('Weak Password', 'Password must be at least 6 characters');
      message.value = 'Password must be at least 6 characters';
      return;
    }


    try {
      isLoading.value = true;
      await _authService.signUp(
        email,
        password,
        data: {
          'first_name': firstName,
          'last_name': lastName,
          'display_name': '$firstName $lastName',
        },
      );
      
      Get.snackbar(
        'Success',
        'Account created! Please check your email for verification.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.1),
        colorText: Colors.green,
        duration: const Duration(seconds: 5),
      );
      
      FocusManager.instance.primaryFocus?.unfocus();
      Get.offAllNamed(AppRoutes.LOGIN);
    } on AuthException catch (e) {
      _showError('Sign Up Failed', e.message);
      message.value = e.message;
    } catch (e) {
      _showError('Sign Up Failed', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> socialSignUp(String provider) async {
    try {
      isLoading.value = true;
      if (provider.toLowerCase() == 'google') {
        await _authService.signInWithGoogle();
      }
      // Note: Supabase handles the user creation automatically on OAuth
    } catch (e) {
      _showError('Social Sign Up Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void _showError(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.red,
      margin: const EdgeInsets.all(15),
    );

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
}