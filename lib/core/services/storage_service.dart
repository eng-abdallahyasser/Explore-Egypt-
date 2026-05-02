import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find();
  
  final GetStorage _storage = GetStorage();
  
  static const String _userKey = 'user_data';
  static const String _isLoggedInKey = 'is_logged_in';

  Future<StorageService> init() async {
    return this;
  }

  // Save user data
  void saveUser(Map<String, dynamic> userData) {
    _storage.write(_userKey, userData);
    _storage.write(_isLoggedInKey, true);
  }

  // Get user data
  Map<String, dynamic>? getUser() {
    return _storage.read(_userKey);
  }

  // Check if user is logged in
  bool isLoggedIn() {
    return _storage.read(_isLoggedInKey) ?? false;
  }

  // Clear storage on logout
  void clearStorage() {
    _storage.erase();
  }
}
