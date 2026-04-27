import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

class ProfileController extends GetxController {
  final userName = "Emul".obs;
  final userEmail = "emul@example.com".obs; // Optional, design doesn't show it but good to have

  void logout() {
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}
