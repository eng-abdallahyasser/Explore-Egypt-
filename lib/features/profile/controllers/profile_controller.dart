import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';

class ProfileController extends GetxController {
  final AuthService _authService = AuthService.to;

  final userName = "".obs;
  final userEmail = "".obs;

  @override
  void onInit() {
    super.onInit();
    final user = _authService.currentUser;
    if (user != null) {
      userName.value = user.userMetadata?['first_name'] ?? "User";
      userEmail.value = user.email ?? "";
    }
  }

  Future<void> logout() async {
    try {
      await _authService.signOut();
      Get.offAllNamed(AppRoutes.LOGIN);
    } catch (e) {
      Get.snackbar('Error', 'Logout failed: $e');
    }
  }
}
