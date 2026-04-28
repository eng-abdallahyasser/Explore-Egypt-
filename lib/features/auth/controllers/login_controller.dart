import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/routes/app_routes.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  final isPasswordVisible = false.obs;
  final isLoading = false.obs;
  final message = ''.obs;

  final AuthService _authService = AuthService.to;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError('Error', 'Please enter both email and password');
      message.value = 'Please enter both email and password';
      return;
    }

    if (!GetUtils.isEmail(email)) {
      _showError('Invalid Email', 'Please enter a valid email address');
      message.value = 'Please enter a valid email address';
      return;
    }

    try {
      isLoading.value = true;
      await _authService.signIn(email, password);
      
      Get.snackbar(
        'Success',
        'Welcome back!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.1),
        colorText: Colors.green,
      );
      
      FocusManager.instance.primaryFocus?.unfocus();
      Get.offAllNamed(AppRoutes.HOME);
    } on AuthException catch (e) {
      _showError('Login Failed', e.message);
      message.value = e.message;
    } catch (e) {
      _showError('Login Failed', 'An unexpected error occurred');
      message.value = 'An unexpected error occurred';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> socialLogin(String provider) async {
    try {
      isLoading.value = true;
      if (provider.toLowerCase() == 'google') {
        await _authService.signInWithGoogle();
      }
    } on AuthException catch (e) {
      _showError('Social Login Failed', e.message);
      message.value = e.message;
    } catch (e) {
      _showError('Social Login Failed', e.toString());
      message.value = e.toString();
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
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
