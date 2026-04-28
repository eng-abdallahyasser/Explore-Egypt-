import 'package:explore_egypt/core/middleware/auth_middleware.dart';
import 'package:explore_egypt/features/home/bindings/home_binding.dart';
import 'package:explore_egypt/features/home/views/home_view.dart';
import 'package:explore_egypt/features/profile/bindings/profile_binding.dart';
import 'package:explore_egypt/features/profile/views/profile_view.dart';
import 'package:explore_egypt/features/auth/bindings/auth_binding.dart';
import 'package:explore_egypt/features/auth/views/login_view.dart';
import 'package:explore_egypt/features/auth/views/signup_view.dart';
import 'package:get/get.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => const SignUpView(),
      binding: AuthBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
