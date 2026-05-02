import 'package:explore_egypt/core/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'storage_service.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  final SupabaseClient _supabase = Supabase.instance.client;

  // Observable user state
  final Rxn<User> user = Rxn<User>();
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Load user from storage initially
    final storedUser = StorageService.to.getUser();
    if (storedUser != null) {
      // We don't have a full User object from Supabase yet, but we know they were logged in
      // This helps the UI show a loading state or the basic user info immediately
    }

    // Listen to auth state changes
    _supabase.auth.onAuthStateChange.listen((data) {
      user.value = data.session?.user;

      if (user.value != null) {
        // Save to GetStorage
        StorageService.to.saveUser({
          'id': user.value!.id,
          'email': user.value!.email,
          'metadata': user.value!.userMetadata,
        });
      } else {
        // Clear GetStorage
        StorageService.to.clearStorage();
      }
    });
  }

  User? get currentUser => _supabase.auth.currentUser;
  Session? get currentSession => _supabase.auth.currentSession;

  Future<void> signUp(
    String email,
    String password, {
    Map<String, dynamic>? data,
  }) async {
    try {
      isLoading.value = true;
      await _supabase.auth.signUp(email: email, password: password, data: data);
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      isLoading.value = true;
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      // Manually save to storage immediately to prevent middleware race conditions
      if (response.user != null) {
        StorageService.to.saveUser({
          'id': response.user!.id,
          'email': response.user!.email,
          'metadata': response.user!.userMetadata,
        });
      }
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      await _supabase.auth.signInWithOAuth(OAuthProvider.google);
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _supabase.auth.signOut();
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }
}
