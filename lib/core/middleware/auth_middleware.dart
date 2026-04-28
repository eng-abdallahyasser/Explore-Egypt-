import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authService = AuthService.to;
    
    // If user is not logged in and trying to access a protected route
    if (authService.currentUser == null && route != AppRoutes.LOGIN && route != AppRoutes.SIGNUP) {
      return const RouteSettings(name: AppRoutes.LOGIN);
    }
    
    // If user is logged in and trying to access login/signup
    if (authService.currentUser != null && (route == AppRoutes.LOGIN || route == AppRoutes.SIGNUP)) {
      return const RouteSettings(name: AppRoutes.HOME);
    }
    
    return null;
  }
}
