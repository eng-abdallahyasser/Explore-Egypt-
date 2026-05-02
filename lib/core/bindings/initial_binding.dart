import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Inject global dependencies here
    Get.put(StorageService(), permanent: true);
    Get.put(AuthService(), permanent: true);
  }
}
