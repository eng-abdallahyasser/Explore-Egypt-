import 'package:explore_egypt/features/auth/controllers/login_controller.dart';
import 'package:explore_egypt/features/auth/controllers/signup_controller.dart';
import 'package:get/get.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
    Get.lazyPut<SignUpController>(() => SignUpController());
  }
}
